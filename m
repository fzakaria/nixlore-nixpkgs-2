From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SuperMicro IPMI seems to be incompatible with NixOS installer's UEFI bootloader
Date: Sat, 29 Oct 2022 12:35:16 +0000
Message-ID: <191999.c1295824088@nixpkgs.nixlore.dev>
In-Reply-To: <191999@nixpkgs.nixlore.dev>
References: <191999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191999#issuecomment-1295824088
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to mention, that if you do NOT use IPMI and boot directly from an USB, it worked just fine for me (using UEFI).

However, I have updated my IPMI version to 3.88, as well as bios version 2.3, and now it works just fine with the virtual media + the video output from IPMI. 

Maybe this is worth a try for you as well @mystica555? :)

EDIT: Related, maybe? https://www.supermicro.com/support/faqs/faq.cfm?faq=30162
