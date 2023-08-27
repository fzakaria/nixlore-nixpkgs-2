From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/calibre-web: add package and enableKepubify options
Date: Sun, 27 Aug 2023 03:58:36 +0000
Message-ID: <251597.rc1306595154@nixpkgs.nixlore.dev>
In-Reply-To: <251597.patch.2c622185a7f9@nixpkgs.nixlore.dev>
References: <251597@nixpkgs.nixlore.dev> <251597.patch.2c622185a7f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251597#discussion_r1306595154
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/calibre-web/default.nix b/pkgs/servers/calibre-web/default.nix
> @@ -44,6 +44,7 @@ python.pkgs.buildPythonApplication rec {
>      flask-wtf
>      flask-limiter
>      iso-639
> +    jsonschema

<del>Just wondering, what required this to be added to the package? Was it just missing, or is it required for kepubify support?</del>

Nvm, just read the PR description...
