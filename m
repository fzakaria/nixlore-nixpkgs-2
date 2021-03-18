From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appdaemon: fix astral dependency
Date: Thu, 18 Mar 2021 22:27:49 +0000
Message-ID: <116777.rc597284308@nixpkgs.nixlore.dev>
In-Reply-To: <116777.patch.1b8bc64e91ef@nixpkgs.nixlore.dev>
References: <116777@nixpkgs.nixlore.dev> <116777.patch.1b8bc64e91ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116777#discussion_r597284308
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/appdaemon.nix b/pkgs/servers/home-assistant/appdaemon.nix
> @@ -6,6 +6,14 @@
>  let
>    python = python3.override {
>      packageOverrides = self: super: {
> +      astral = super.astral.overridePythonAttrs (oldAttrs: rec {

Can you add a link to an upstream issue?
