From: "rytec-nl" <rytec-nl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sun, 13 Feb 2022 15:10:05 +0000
Message-ID: <153072.rc805348433@nixpkgs.nixlore.dev>
In-Reply-To: <153072.rc784957908@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.rc784957908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r805348433
X-GitHub-Login: rytec-nl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/nomachine.nix b/nixos/modules/services/admin/nomachine.nix
> @@ -0,0 +1,258 @@
> [...]
> +          "nxserver/etc/keys/host"
> +          "nxserver/scripts"
> +          "nxserver/tmp"
> +          "nxserver/nx"
> +        ];
> +
> +        RuntimeDirectory = [ "nxserver" "nxserver/run" ];
> +        RuntimeDirectoryPreserve = true;

Its not :) Left over from testing.
