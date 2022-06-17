From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scanning with utsushi results in SIGPIPE after upgrade to 22.05
Date: Fri, 17 Jun 2022 18:49:05 +0000
Message-ID: <177572.c1159147007@nixpkgs.nixlore.dev>
In-Reply-To: <177572@nixpkgs.nixlore.dev>
References: <177572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177572#issuecomment-1159147007
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @xaverdh, but unfortunately this didn't help.
I'm still seeing references to `ocr-engine-getrotate` in the [strace](https://gist.github.com/esclear/71cee03b469c058277138445db085436#file-scanimage-strace-L540-L541) where I suspect that I should see references to tesseract instead.

It would be sufficient for me to deactivate all the postprocessing that happens, but this doesn't seem  intended feature in utsushi :/
