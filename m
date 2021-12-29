From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goredo: init at 1.21.0
Date: Wed, 29 Dec 2021 10:25:13 +0000
Message-ID: <141769.rc776255130@nixpkgs.nixlore.dev>
In-Reply-To: <141769.patch.4b960ba99593@nixpkgs.nixlore.dev>
References: <141769@nixpkgs.nixlore.dev> <141769.patch.4b960ba99593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141769#discussion_r776255130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/goredo/fix-tests.diff b/pkgs/development/tools/build-managers/goredo/fix-tests.diff
> @@ -0,0 +1,36 @@
> +diff -ur goredo-1.4.1/t/apenwarr/105-sympath/all.do goredo-1.4.1.new/t/apenwarr/105-sympath/all.do
> +--- goredo-1.4.1/t/apenwarr/105-sympath/all.do	2021-04-29 14:03:11.000000000 +0200
> ++++ goredo-1.4.1.new/t/apenwarr/105-sympath/all.do	2021-05-10 15:04:46.912799930 +0200

```suggestion
+++ goredo-1.4.1/t/apenwarr/105-sympath/all.do	2021-05-10 15:04:46.912799930 +0200
```
Shouldn't this be like the above to apply correct?
