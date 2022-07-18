From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] instaloader: init at 4.9.2
Date: Mon, 18 Jul 2022 10:11:10 +0000
Message-ID: <180851.rc923175573@nixpkgs.nixlore.dev>
In-Reply-To: <180851@nixpkgs.nixlore.dev>
References: <180851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180851#discussion_r923175573
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/instaloader/default.nix b/pkgs/development/python-modules/instaloader/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  propagatedBuildInputs = [
> +    requests
> +    sphinx
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://instaloader.github.io/";
> +    description = "Download pictures (or videos) along with their captions and other metadata from Instagram.";

description should not end with '.'
