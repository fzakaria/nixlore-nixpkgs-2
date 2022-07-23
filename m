From: "itihas" <itihas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/hadoop: init HBase submodule
Date: Sat, 23 Jul 2022 06:25:51 +0000
Message-ID: <171949.r1048508198@nixpkgs.nixlore.dev>
In-Reply-To: <171949@nixpkgs.nixlore.dev>
References: <171949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171949#pullrequestreview-1048508198
X-GitHub-Login: itihas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reviewing with passing Hadoop familiarity

- hbase master and regionserver running as hbase user
- per the test, the network config is good for zk connection, table creation, master and regionserver reports
- hbase-site.xml is available to change

This is usable to deploy hbase.

Reviewed-by: itihas <itihas@users.noreply.github.com>
