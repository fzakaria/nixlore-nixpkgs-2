From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] element-desktop: build native modules
Date: Fri, 06 Aug 2021 15:18:09 +0000
Message-ID: <132633.c894331981@nixpkgs.nixlore.dev>
In-Reply-To: <132633@nixpkgs.nixlore.dev>
References: <132633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132633#issuecomment-894331981
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me `nixpkgs-review pr 132633` compiles and runs (and does not complain about missing seshat or keytar). But I get the `Error opening the database: SqlCipherError("Sqlcipher support is missing")`
 Error also described in https://github.com/NixOS/nixpkgs/pull/124907#issuecomment-872075586 by @wucke13
