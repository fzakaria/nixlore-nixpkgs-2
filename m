From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 1.21.2 -> 1.22.0
Date: Wed, 28 Oct 2020 09:57:21 +0000
Message-ID: <101853.rc513314395@nixpkgs.nixlore.dev>
In-Reply-To: <101853.rc512812468@nixpkgs.nixlore.dev>
References: <101853@nixpkgs.nixlore.dev> <101853.rc512812468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101853#discussion_r513314395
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

So you're right, this is strictly speaking an optional dependency. Should we exclude it for now or leave it for folks who want to do some work to get workers running?
