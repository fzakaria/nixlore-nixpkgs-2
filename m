From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc6, gcc7, gcc8, gcc9, gcc10, gcc11: do not modify code in prePatch
Date: Mon, 10 May 2021 21:15:31 +0000
Message-ID: <121772.c837354930@nixpkgs.nixlore.dev>
In-Reply-To: <121772@nixpkgs.nixlore.dev>
References: <121772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121772#issuecomment-837354930
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, simple `prePatch = "";` would avoid the -linux rebuilds (gcc9 for aarch64, gcc10 for others), but I expect the change doesn't hurry because it just addresses some hypothetical future situation.
