From: "remgodow" <remgodow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Fri, 01 Oct 2021 10:41:14 +0000
Message-ID: <136998.rc720141435@nixpkgs.nixlore.dev>
In-Reply-To: <136998.rc720015433@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev> <136998.rc720015433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#discussion_r720141435
X-GitHub-Login: remgodow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jdownloader2/default.nix b/pkgs/applications/networking/jdownloader2/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  nativeBuildInputs = [ imagemagick copyDesktopItems ];
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "JDownloader 2";
> +      exec = wrapper;
> +      icon = "jdownloader";
> +      comment = "Free, open-source download management tool.";

As for the package name, I can change that as well. For quite some time there were jdownloader and jdownloader2, the jdownloader is obsolete by now, but few people still use the jdownloader2 name as you can see on the repology https://repology.org/projects/?search=jdownloader
