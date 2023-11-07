From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Tue, 07 Nov 2023 22:55:42 +0000
Message-ID: <160346.rc1385698079@nixpkgs.nixlore.dev>
In-Reply-To: <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1385698079
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/README.md b/pkgs/servers/home-assistant/custom-components/README.md
> @@ -0,0 +1,57 @@
> [...]
> +
> +Python runtime dependencies can be directly consumed as unqualified
> +function arguments. Pass them into `propagatedBuildInputs`, for them to
> +be available to Home Assistant.
> +
> +Out-of-tree components need to use python packages from
> +`home-assistant.python.pkgs` as to not introduce conflicting package
> +versions into Python environment.

into the*
