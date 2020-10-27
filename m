From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 1.21.2 -> 1.22.0
Date: Tue, 27 Oct 2020 16:18:17 +0000
Message-ID: <101853.rc512834265@nixpkgs.nixlore.dev>
In-Reply-To: <101853.rc512812468@nixpkgs.nixlore.dev>
References: <101853@nixpkgs.nixlore.dev> <101853.rc512812468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101853#discussion_r512834265
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -53,6 +53,7 @@ buildPythonApplication rec {
>      typing-extensions
>      authlib
>      pyjwt
> +    hiredis

Without adding this dependency, the build would've failed locally. OTOH I don't see a change in the relevant files, so I may need to recheck that.
