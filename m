From: "rytec-nl" <rytec-nl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sun, 17 Apr 2022 21:23:49 +0000
Message-ID: <153072.rc851805433@nixpkgs.nixlore.dev>
In-Reply-To: <153072.rc851675568@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.rc851675568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r851805433
X-GitHub-Login: rytec-nl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/nomachine.nix b/nixos/modules/services/admin/nomachine.nix
> @@ -0,0 +1,310 @@
> [...]
> +    };
> +
> +    users.groups = {
> +      "nx" = {};
> +    };
> +
> +    services.nxserver = {
> +      serverSettings = {

Makes sense, I added it to the `serverSettings`.
