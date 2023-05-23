From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/legit: init
Date: Tue, 23 May 2023 16:09:15 +0000
Message-ID: <233619.rc1202634653@nixpkgs.nixlore.dev>
In-Reply-To: <233619.patch.8d3370e6cee9@nixpkgs.nixlore.dev>
References: <233619@nixpkgs.nixlore.dev> <233619.patch.8d3370e6cee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233619#discussion_r1202634653
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/legit.nix b/nixos/tests/legit.nix
> @@ -0,0 +1,60 @@
> [...]
> +    ratsclub;
> +
> +  port = 5000;
> +  scanPath = "/var/lib/legit";
> +in
> +{
> +  name = "legit-web";
> +  meta.maintainers = [ ratsclub ];

```suggestion
  meta.maintainers = [ lib.maintainers.ratsclub ];
```
