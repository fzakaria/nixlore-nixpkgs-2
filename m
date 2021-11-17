From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hbase: add settings option for hbase-site.xml
Date: Wed, 17 Nov 2021 12:45:01 +0000
Message-ID: <146343.r808535217@nixpkgs.nixlore.dev>
In-Reply-To: <146343@nixpkgs.nixlore.dev>
References: <146343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146343#pullrequestreview-808535217
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works... but after reading up on this file wouldn't it be much more fun if instead we added a `settings` option and users could configure the entire file? Like so:
```nix
services.hbase.settings = {
  "hbase.master.info.port" = 60010;
  "hbase.cluster.distributed" = true;
  # any property here! etc...
};
```

Does that sound appealing to you?
