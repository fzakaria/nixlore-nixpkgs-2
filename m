From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyradio: add requests and dnspython modules
Date: Wed, 22 Dec 2021 11:16:29 +0000
Message-ID: <151584.rc773809181@nixpkgs.nixlore.dev>
In-Reply-To: <151584.rc773559358@nixpkgs.nixlore.dev>
References: <151584@nixpkgs.nixlore.dev> <151584.rc773559358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151584#discussion_r773809181
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pyradio/default.nix b/pkgs/applications/audio/pyradio/default.nix
> @@ -11,6 +11,15 @@ python3Packages.buildPythonApplication rec {
> [...]
>    };
>  
> +  propagatedBuildInputs = with python3Packages; [
> +    dnspython
> +    requests
> +  ];
> +
> +  prePatch = ''

Look good to me. It may take a while for some committer to merge it.
