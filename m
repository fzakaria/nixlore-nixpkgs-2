From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia driver build failure on 21.05
Date: Fri, 06 Aug 2021 10:03:38 +0000
Message-ID: <132840.c894152277@nixpkgs.nixlore.dev>
In-Reply-To: <132840@nixpkgs.nixlore.dev>
References: <132840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132840#issuecomment-894152277
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe anyone is welcome to submit such patches into NixPkgs as fast as they can.

Using `meta.broken` conditioned on kernel version sounds suitable here, forcing an evaluation-time error unless overridden.  (and update the condition along with bumps and patches)
