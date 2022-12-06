From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Tue, 06 Dec 2022 09:01:20 +0000
Message-ID: <193216.rc1040678471@nixpkgs.nixlore.dev>
In-Reply-To: <193216.rc1040082812@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.rc1040082812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1040678471
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nimbus/default.nix b/pkgs/applications/blockchains/nimbus/default.nix
> @@ -0,0 +1,64 @@
> +{
> +  stdenv, fetchgit, lib, nim, which, writeScriptBin,
> +  # Options: nimbus_light_client, nimbus_validator_client, nimbus_signing_node
> +  makeTargets ? [ "nimbus_beacon_node" ],
> +  # WARNING: CPU optmizations that make binary not portable.
> +  nativeBuild ? false

@SuperSandro2000 what do you mean by "gate"?
@zah can you please comment on options available to use for native compilation?
