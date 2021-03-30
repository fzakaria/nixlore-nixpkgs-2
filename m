From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diesel-cli: 1.4.0 -> 1.4.1
Date: Tue, 30 Mar 2021 08:17:57 +0000
Message-ID: <117956.rc603881525@nixpkgs.nixlore.dev>
In-Reply-To: <117956.patch.44479cefbd08@nixpkgs.nixlore.dev>
References: <117956@nixpkgs.nixlore.dev> <117956.patch.44479cefbd08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117956#discussion_r603881525
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/diesel-cli/fix-deprecated.patch b/pkgs/development/tools/diesel-cli/fix-deprecated.patch
> @@ -0,0 +1,10 @@
> +diff --git a/diesel/src/query_builder/insert_statement/mod.rs b/diesel/src/query_builder/insert_statement/mod.rs
> +index b6bb34df9d..7486eb7a59 100644
> +--- a/diesel/src/query_builder/insert_statement/mod.rs
> ++++ b/diesel/src/query_builder/insert_statement/mod.rs
> +@@ -1,3 +1,5 @@
> ++#![allow(useless_deprecated)]

Should we try to upstream this patch as well?
