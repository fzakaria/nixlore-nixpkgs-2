From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: 2.4.1 -> 2.4.3
Date: Tue, 22 Nov 2022 20:35:47 +0000
Message-ID: <202208.rc1029796155@nixpkgs.nixlore.dev>
In-Reply-To: <202208.rc1028275253@nixpkgs.nixlore.dev>
References: <202208@nixpkgs.nixlore.dev> <202208.rc1028275253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202208#discussion_r1029796155
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/0001-Revert-fix-yarn-warning-from-d3-color-27139.patch b/pkgs/development/python-modules/apache-airflow/0001-Revert-fix-yarn-warning-from-d3-color-27139.patch
> @@ -0,0 +1,51 @@
> [...]
> +index bafd63a368..dad0ebabab 100644
> +--- a/airflow/www/yarn.lock
> ++++ b/airflow/www/yarn.lock
> +@@ -4518,10 +4518,15 @@ d3-collection@1, d3-collection@^1.0.4:
> +   resolved "https://registry.yarnpkg.com/d3-collection/-/d3-collection-1.0.7.tgz#349bd2aa9977db071091c13144d5e4f16b5b310e"
> +   integrity sha512-ii0/r5f4sjKNTfh84Di+DpztYwqKhEyUlKoPrzUFfeSkWxjW49xU2QzO9qrPrNkpdI0XJkfzvmTu8V2Zylln6A==
> +
> +-d3-color@1, "d3-color@1 - 2", d3-color@^3.1.0:

Does this patch actually need to be included in-repo or can it be grabbed via `fetchpatch` with the `revert = true` argument?
