From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system.boot.kernel: warn about requiredKernelConfig limitations
Date: Mon, 24 Apr 2023 22:12:21 +0000
Message-ID: <228000.c1520896228@nixpkgs.nixlore.dev>
In-Reply-To: <228000@nixpkgs.nixlore.dev>
References: <228000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228000#issuecomment-1520896228
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dreamt at some point of being able to check the kernel config against requiredKernelConfig and requiredKernelConfig being loaded from analyzing the installed derivations but options change names between kernel releases (sometimes) and this is hard to check anyway between programs requiring an option as module etc.  It would still be valuable IMO in the "meta" attribute of derivations.
