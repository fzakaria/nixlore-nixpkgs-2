From: "j-steinbach" <j-steinbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyradio: add requests and dnspython modules
Date: Wed, 22 Dec 2021 09:25:00 +0000
Message-ID: <151584.rc773733153@nixpkgs.nixlore.dev>
In-Reply-To: <151584.rc773559358@nixpkgs.nixlore.dev>
References: <151584@nixpkgs.nixlore.dev> <151584.rc773559358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151584#discussion_r773733153
X-GitHub-Login: j-steinbach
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

Alright, hopefully the formatting works now.

How do I add myself as maintainer? Do I create a commit and add myself to the https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix? And then do I create another commit to add myself as a maintainer to pyradio?
