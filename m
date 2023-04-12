From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: v4l2loopback: incompatible with kernel 6.2.10 (boot hangs)
Date: Wed, 12 Apr 2023 07:43:39 +0000
Message-ID: <225855.c1504814458@nixpkgs.nixlore.dev>
In-Reply-To: <225855@nixpkgs.nixlore.dev>
References: <225855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225855#issuecomment-1504814458
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@seqizz your kernel is tainted. What proprietary OOT module is loaded here? Get rid of that and test again.
