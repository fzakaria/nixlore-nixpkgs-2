From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move GCE config to google-guest-agent
Date: Wed, 05 Jan 2022 11:26:51 +0000
Message-ID: <150837.rc778745819@nixpkgs.nixlore.dev>
In-Reply-To: <150837.rc778722707@nixpkgs.nixlore.dev>
References: <150837@nixpkgs.nixlore.dev> <150837.rc778722707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150837#discussion_r778745819
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-guest-agent/default.nix b/pkgs/tools/virtualization/google-guest-agent/default.nix
> @@ -0,0 +1,40 @@
> +{ buildGoModule, fetchFromGitHub, lib, coreutils }:
> +
> +buildGoModule rec {
> +  pname = "guest-agent";
> +  version = "20211214.00";
> +  owner = "GoogleCloudPlatform";
> +  rev = version;

Good catch, guess I just copied that from somewhere. Fixed.
