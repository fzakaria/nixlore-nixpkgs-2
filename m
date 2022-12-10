From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rtw89 kernel module broken on current default kernel 5.15
Date: Sat, 10 Dec 2022 17:03:39 +0000
Message-ID: <177844.c1345327278@nixpkgs.nixlore.dev>
In-Reply-To: <177844@nixpkgs.nixlore.dev>
References: <177844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177844#issuecomment-1345327278
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the exact same message:
`RIP: 0010:rtw89_fw_download+0x6a/0x3e0 [rtw89core]`

Just in case someone else is still fighting this on 22.05, updating the rtw89 module to today's git version seems to fix this issue for me, though I'm about to switch to 22.11.
