From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weka: use openjdk11
Date: Sun, 06 Nov 2022 00:09:56 +0000
Message-ID: <199747.c1304673380@nixpkgs.nixlore.dev>
In-Reply-To: <199747@nixpkgs.nixlore.dev>
References: <199747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199747#issuecomment-1304673380
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I downloaded the `weka-3-9-6-azul-zulu-linux.zip` file. It includes a `weka.sh` script, that pass a bunch of `--add-opens` flags that we should replicate here, and probably will fix the issue you're seeing.

I would prefer that we package this script or replicate the flags inside the `makeWrapper` argument, since this is more aligned with upstream. However, if the maintainer (@mimame) thinks the current approach is fine I am also fine.
