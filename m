From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: build with Python 3.9
Date: Fri, 19 Aug 2022 22:21:18 +0000
Message-ID: <182858.rc950588186@nixpkgs.nixlore.dev>
In-Reply-To: <182858.rc946780765@nixpkgs.nixlore.dev>
References: <182858@nixpkgs.nixlore.dev> <182858.rc946780765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182858#discussion_r950588186
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -192,6 +192,8 @@ buildPythonApplication rec {
>      inherit manual;
>    };
>  
> +  disabled = pythonAtLeast "3.10";

Removed this as it is unnecessary.
