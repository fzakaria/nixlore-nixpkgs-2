From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.24.0 -> 3.24.1
Date: Thu, 25 Aug 2022 11:38:36 +0000
Message-ID: <187582.c1227143356@nixpkgs.nixlore.dev>
In-Reply-To: <187582@nixpkgs.nixlore.dev>
References: <187582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187582#issuecomment-1227143356
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried `x86_64-darwin`, at least partially.  I don't have access to a sufficiently powerful machine to fully rebuild its stdenv (it would take at least 24h, I think).  It's just a minor bump and first cmake build and several dependents were fine, so I'll hope it's OK and we'll deal with it during `staging-next` stabilization otherwise.
