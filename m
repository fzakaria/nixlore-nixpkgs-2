From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox hardware video acceleration failes due to missing kcmp() system call
Date: Fri, 12 Feb 2021 07:38:48 +0000
Message-ID: <112082.c778033088@nixpkgs.nixlore.dev>
In-Reply-To: <112082@nixpkgs.nixlore.dev>
References: <112082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112082#issuecomment-778033088
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect it's worth getting `kcmp()` by default.  I believe we'll be defaulting to 5.4 or 5.10 kernels for quite some time (about a year at least) and those branches surely won't change in this respect anymore.  (I assume they need `CHECKPOINT_RESTORE` for `kcmp()` but I haven't verified that.)
