From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: warn about use of stdenv.glibc
Date: Wed, 25 May 2022 12:45:23 +0000
Message-ID: <172391.c1137194133@nixpkgs.nixlore.dev>
In-Reply-To: <172391@nixpkgs.nixlore.dev>
References: <172391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172391#issuecomment-1137194133
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix'd up the commit that did this 

```diff
      extraBuildInputs = (old.extraBuildInputs or []) ++ [
-        stdenv0.glibc.static
+        pkgs.glibc.static
      ];
