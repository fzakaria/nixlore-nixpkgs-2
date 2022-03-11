From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-browser: mark insecure
Date: Fri, 11 Mar 2022 16:01:51 +0000
Message-ID: <163674.rc824854256@nixpkgs.nixlore.dev>
In-Reply-To: <163674.patch.dde9e8d07061@nixpkgs.nixlore.dev>
References: <163674@nixpkgs.nixlore.dev> <163674.patch.dde9e8d07061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163674#discussion_r824854256
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
> @@ -132,5 +132,12 @@ stdenv.mkDerivation rec {
>      license = licenses.unfree;
>      maintainers = with maintainers; [ dan4ik605743 ];
>      platforms = [ "x86_64-linux" ];
> +
> +    knownVulnerabilities = [
> +      ''
> +      Trusts a Russian government issued CA certificate for some websites.
> +      See https://habr.com/en/company/yandex/blog/655185/ (Russian) for details.

Would it be worth it or ideal to archive this page in its current form and link to that (e.g. using some service like archive.org's Wayback Machine)?
