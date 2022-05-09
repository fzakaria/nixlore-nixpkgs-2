From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {teamviewer, pygtk}: set outputs to reduce runtime closure
Date: Mon, 09 May 2022 00:20:13 +0000
Message-ID: <171640.rc867562105@nixpkgs.nixlore.dev>
In-Reply-To: <171640.rc867557775@nixpkgs.nixlore.dev>
References: <171640@nixpkgs.nixlore.dev> <171640.rc867557775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171640#discussion_r867562105
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
> @@ -6,6 +6,7 @@
>  
>  mkDerivation rec {
>    pname = "teamviewer";
> +  outputs = [ "out" "dev" ];

It should contain the dev qtquickcontrols dependency
