From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Fri, 01 Oct 2021 07:41:04 +0000
Message-ID: <136998.rc720015433@nixpkgs.nixlore.dev>
In-Reply-To: <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev> <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#discussion_r720015433
X-GitHub-Login: milahu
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

imho, "FOSS" is not relevant here. i would just say "Download manager"
(you can download all kinds of files with jd, also youtube videos ...)
