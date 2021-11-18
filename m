From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hbase: add settings option for hbase-site.xml
Date: Thu, 18 Nov 2021 03:54:56 +0000
Message-ID: <146343.c972499577@nixpkgs.nixlore.dev>
In-Reply-To: <146343@nixpkgs.nixlore.dev>
References: <146343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146343#issuecomment-972499577
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, the example config seems only contains two types of `int` and `bool`.
We also needs `str` types to put `logDir` & `dataDir`, changes performed.
