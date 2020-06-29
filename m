From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.e1000e: 3.3.5.3 -> 3.8.4
Date: Mon, 29 Jun 2020 18:26:48 +0000
Message-ID: <91444.c651285517@nixpkgs.nixlore.dev>
In-Reply-To: <91444@nixpkgs.nixlore.dev>
References: <91444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91444#issuecomment-651285517
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your feedback. I am new to NixOS, and this is my first (tentative) contribution to nixpkgs, so I appreciate your guiding comments.

To recreate the failure on my machine I used `nixpkgs-review`. I then amended my earlier commit to fix the issue, and ran `nixpkgs-review rev HEAD` which resulted in:

```
...
2 packages updated:
linuxPackages_4_4.e1000e (3.3.5.3-4.4.228 → 3.8.4-4.4.228) ↩
linuxPackages_4_9.e1000e (3.3.5.3-4.9.228 → 3.8.4-4.9.228)
...
```
(Newline added by me, for readbility.)

I interpreted this output as an indication that my fix indeed works and force-pushed. Please check again.

Another (slightly off-topic) question: I am running Linux 5.7.4 (via `boot.kernelPackages = pkgs.linuxPackages_latest`) and am wondering whether my changes to `e1000e` will be available with Linux 5.7.4 as well, since the output (pasted above) only talks about 4.4 and 4.9. Probably I do not understand how `pkgs.linuxPackages_*` is constructed well enough. Could you please give me some direction for my research?
