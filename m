From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSS issue prevent apps to connect anymore
Date: Mon, 27 Jul 2020 14:30:11 +0000
Message-ID: <93955.c664431357@nixpkgs.nixlore.dev>
In-Reply-To: <93955@nixpkgs.nixlore.dev>
References: <93955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93955#issuecomment-664431357
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have issues with qutebrowser aswell, with every https:// site, http:// works.
Getting errors like this:
```
[17193:17227:0727/133405.557216:ERROR:cert_verify_proc_nss.cc(977)] CERT_PKIXVerifyCert for www.google.com failed err=-5992
```
But my qutebrowser uses QtWebEngine, not WebKit afaik.
I've rolled back so can't double check.
