From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Octoprint vcgencmd patch
Date: Sun, 29 Jan 2023 07:05:53 +0000
Message-ID: <213201.rc1089880567@nixpkgs.nixlore.dev>
In-Reply-To: <213201.patch.244a6fcc9b3b@nixpkgs.nixlore.dev>
References: <213201@nixpkgs.nixlore.dev> <213201.patch.244a6fcc9b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213201#discussion_r1089880567
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -209,6 +213,7 @@ let
>                  rm pytest.ini
>                '';
>  
> +

Remove the newline here.
