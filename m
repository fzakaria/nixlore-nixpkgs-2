From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.nvidia.prime BusId does not allow other than numeric values
Date: Wed, 30 Aug 2023 21:13:08 +0000
Message-ID: <252435.c1699850740@nixpkgs.nixlore.dev>
In-Reply-To: <252435@nixpkgs.nixlore.dev>
References: <252435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252435#issuecomment-1699850740
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's correct.
It expects a binary value and `lspci`/`lshw` shows a hex value, convert it.
