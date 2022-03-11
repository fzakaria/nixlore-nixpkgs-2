From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-browser: mark insecure
Date: Fri, 11 Mar 2022 16:03:10 +0000
Message-ID: <163674.rc824855472@nixpkgs.nixlore.dev>
In-Reply-To: <163674.rc824854256@nixpkgs.nixlore.dev>
References: <163674@nixpkgs.nixlore.dev> <163674.rc824854256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163674#discussion_r824855472
X-GitHub-Login: K900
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

Wayback Machine is blocked in Russia by default, so probably not a good idea to link to it directly, but I'll get it to save the page in a sec.
