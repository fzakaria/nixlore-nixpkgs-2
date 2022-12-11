From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/lib-functions: remove warnings, add `versions`, `cli`
Date: Sun, 11 Dec 2022 16:47:41 +0000
Message-ID: <205643.rc1045263949@nixpkgs.nixlore.dev>
In-Reply-To: <205643.patch.5782c3d802d9@nixpkgs.nixlore.dev>
References: <205643@nixpkgs.nixlore.dev> <205643.patch.5782c3d802d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205643#discussion_r1045263949
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
> @@ -1,12 +1,10 @@
> -# Generates the documentation for library functons via nixdoc. To add
> -# another library function file to this list, the include list in the
> -# file `doc/functions/library.xml` must also be updated.

Isn't this still the case?
I think it's quite feasible to generate that file though, in the derivation below.
