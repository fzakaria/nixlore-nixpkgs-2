From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.xz: init at 5.0.8
Date: Thu, 15 Jun 2023 13:42:20 +0000
Message-ID: <237870.rc1231037949@nixpkgs.nixlore.dev>
In-Reply-To: <237870.rc1230986061@nixpkgs.nixlore.dev>
References: <237870@nixpkgs.nixlore.dev> <237870.rc1230986061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237870#discussion_r1231037949
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
> @@ -83,6 +89,7 @@ lib.makeScope
>        echo ${heirloom.tests.get-version}
>        echo ${mes.compiler.tests.get-version}
>        echo ${tinycc-mes.compiler.tests.chain}
> +      # echo ${xz.tests.get-version}

Thanks for the catch!
