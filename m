From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Wed, 15 Mar 2023 14:27:40 +0000
Message-ID: <193679.rc1137173849@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1126885780@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1126885780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1137173849
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/nwaku.md b/nixos/modules/services/security/nwaku.md
> @@ -0,0 +1,41 @@
> [...]
> +    url = "enrtree://AOGECG2SPND25EEFMAJ5WF3KSGJNSGV356DSTL2YVLLZWIV6SAYBM@prod.nodes.status.im";
> +  };
> +  storeMessage = {
> +    retentionPolicy = "time:${toString (7*24*60*60)}"; # 7 days
> +  };
> +};
> +```
> +This node will store 30 days worth of messages it will receive under `/var/run/nwaku`.

But those are not temporary files. That's the store of historical messages.
