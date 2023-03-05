From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: sparklyr environment variables
Date: Sun, 05 Mar 2023 21:32:42 +0000
Message-ID: <219439.c1455212908@nixpkgs.nixlore.dev>
In-Reply-To: <219439@nixpkgs.nixlore.dev>
References: <219439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219439#issuecomment-1455212908
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you can get the prefix from the python interpreter:
```
${pkgs.python3Packages.pyspark}/lib/${pkgs.python3Packages.python.libPrefix}/site-packages/pyspark
```
