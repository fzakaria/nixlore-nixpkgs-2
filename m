From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build linux-headers on armv6l
Date: Tue, 06 Jul 2021 14:19:49 +0000
Message-ID: <107386.c874802964@nixpkgs.nixlore.dev>
In-Reply-To: <107386@nixpkgs.nixlore.dev>
References: <107386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107386#issuecomment-874802964
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, looks like the OS killed it? - maybe OOM?
> I guess there is a way to reduce memory load by reducing the number of parallel jobs?

I had no issues building the entire system (with a few tweaks) on armv7l virtual machine with 4 cores and 4G of RAM.
You can try building with `-j1 --cores 1`. Do you use NixOS? If not, is nix installed in multi-user mode?
