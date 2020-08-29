From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Sat, 29 Aug 2020 23:39:48 +0000
Message-ID: <96638.c683354261@nixpkgs.nixlore.dev>
In-Reply-To: <96638@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#issuecomment-683354261
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You use it as a python package. But have some applications for setup.

Normal user case is: 
1. `$ databricks-connect configure` configure connection to databricks cluster
2. ` $ databricks-connect test` test environment and connection to cluster
3.  Then you use it as a package in your python script. But with the name `pyspark`.
```
from pyspark.sql import SparkSession

spark = SparkSession.builder.getOrCreate()
```
