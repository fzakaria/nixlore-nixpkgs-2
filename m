From: "ludovicc" <ludovicc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 2.2.1 -> 2.6.1
Date: Thu, 16 Jul 2020 16:35:58 +0000
Message-ID: <93084.rc455920314@nixpkgs.nixlore.dev>
In-Reply-To: <93084.rc455888413@nixpkgs.nixlore.dev>
References: <93084@nixpkgs.nixlore.dev> <93084.rc455888413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93084#discussion_r455920314
X-GitHub-Login: ludovicc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/update.sh b/pkgs/tools/admin/pulumi/update.sh
> @@ -1,15 +1,19 @@
> [...]
> -    ["aws"]="2.5.0"
> -    ["gcp"]="3.6.0"
> -    ["random"]="2.1.1"
> -    ["kubernetes"]="2.2.0"
> -    ["postgresql"]="2.1.1"
> -)
> +# bash 3 compatible for Darwin
> +plugins=(       "aws"    "gcp"    "random" "kubernetes" "postgresql");

yes, I have a better solution as you have suggested
