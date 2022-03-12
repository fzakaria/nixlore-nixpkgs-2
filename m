From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14.{mlir,flang}: init
Date: Sat, 12 Mar 2022 18:09:20 +0000
Message-ID: <163878.c1065933205@nixpkgs.nixlore.dev>
In-Reply-To: <163878@nixpkgs.nixlore.dev>
References: <163878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163878#issuecomment-1065933205
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Put these in 'tools' since while MLIR is largely a library here, it's not a runtime library like the others.
