From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Fri, 25 Jun 2021 07:23:43 +0000
Message-ID: <127151.c868284444@nixpkgs.nixlore.dev>
In-Reply-To: <127151@nixpkgs.nixlore.dev>
References: <127151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127151#issuecomment-868284444
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> restarted it

Unfortunately Hydra doesn't have a way of restarting everything that was failed by a particular build.  You can just restart one-by-one or everything.  Well, thanks to periodic ZHF, restarting everything shouldn't be that costly (after ensuring the individual failure succeeds).  So I did that now; there was a different transient issue on aarch64-linux, too.
