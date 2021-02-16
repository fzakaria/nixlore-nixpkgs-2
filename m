From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add python-engineio_3 and python-socketio_4
Date: Tue, 16 Feb 2021 19:13:16 +0000
Message-ID: <113247.rc577071841@nixpkgs.nixlore.dev>
In-Reply-To: <113247.rc576586872@nixpkgs.nixlore.dev>
References: <113247@nixpkgs.nixlore.dev> <113247.rc576586872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113247#discussion_r577071841
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-engineio/3.nix b/pkgs/development/python-modules/python-engineio/3.nix
> @@ -0,0 +1,62 @@
> [...]
> +, fetchFromGitHub
> +, aiohttp
> +, eventlet
> +, iana-etc
> +, libredirect
> +, mock
> +, requests
> +, six

Actually this should be a propagatedBuildInput, fixed, thanks.
