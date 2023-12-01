From: "alex-fu27" <alex-fu27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC]
Date: Fri, 01 Dec 2023 09:34:03 +0000
Message-ID: <122918.c1835766503@nixpkgs.nixlore.dev>
In-Reply-To: <122918@nixpkgs.nixlore.dev>
References: <122918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122918#issuecomment-1835766503
X-GitHub-Login: alex-fu27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that is very common. It is a bug in your BIOS, that the kernel is complaining about. Most firmwares are not completely standards compliant and are thrown onto the market as soon as they can barely boot Windows. You can probably patch the kernel to omit it.
