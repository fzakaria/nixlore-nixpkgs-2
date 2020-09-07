From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `types.orderOf`
Date: Mon, 07 Sep 2020 19:53:13 +0000
Message-ID: <97392.rc484555424@nixpkgs.nixlore.dev>
In-Reply-To: <97392.patch.444b78fed474@nixpkgs.nixlore.dev>
References: <97392@nixpkgs.nixlore.dev> <97392.patch.444b78fed474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97392#discussion_r484555424
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -302,6 +302,86 @@ rec {
> [...]
> +          options = {
> +            data = mkOption {
> +              type = elemType;
> +              description = ''
> +                The contents of the DAG entry.
> +              '';
> +            };
> +            after = mkOption {

Could take the opportunity to change the names of `after` and `before`? E.g., `wantedBy` and `wants` to match the naming in systemd.
