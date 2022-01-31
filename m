From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Mon, 31 Jan 2022 19:23:46 +0000
Message-ID: <153386.rc795992400@nixpkgs.nixlore.dev>
In-Reply-To: <153386.rc795964941@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev> <153386.rc795964941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#discussion_r795992400
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -287,7 +287,7 @@ in {
>            # Components that require access to serial devices (/dev/tty*)
>            # List generated from home-assistant documentation:
>            #   git clone https://github.com/home-assistant/home-assistant.io/
> -          #   cd source/_integrations
> +          #   cd ${src.name}/_integrations

correct, but eventually I'll fix it when pruning the commits :)
