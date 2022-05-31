From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbpf: Use kernel sources instead of mirror
Date: Tue, 31 May 2022 18:35:43 +0000
Message-ID: <175622.c1142515427@nixpkgs.nixlore.dev>
In-Reply-To: <175622@nixpkgs.nixlore.dev>
References: <175622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175622#issuecomment-1142515427
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, if your aim was to synchronize versions of `libbpf` attribute and `linuxHeaders` attribute, this doesn't achieve that.

That was kind of a secondary concern. I realize that the boot params specify the running kernel and such. I mostly wanted to make it possible to use the libbpf specifically for a kernel version.  (This is mostly from my recent experience writing bpf programs and sometimes encountering what seem to be compatibility issues).
