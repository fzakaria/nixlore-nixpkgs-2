From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: move availableComponents to passthru
Date: Wed, 16 Jun 2021 13:33:26 +0000
Message-ID: <127091.rc652693724@nixpkgs.nixlore.dev>
In-Reply-To: <127091.patch.fcb6e881c253@nixpkgs.nixlore.dev>
References: <127091@nixpkgs.nixlore.dev> <127091.patch.fcb6e881c253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127091#discussion_r652693724
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -798,6 +796,7 @@ in with py.pkgs; buildPythonApplication rec {
>    '';
>  
>    passthru = {
> +    inherit availableComponents;

What do we expose this for?
