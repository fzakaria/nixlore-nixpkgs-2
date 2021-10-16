From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfcj5320dw{lpr,cupswrapper}: init at 3.0.1-1
Date: Sat, 16 Oct 2021 22:32:00 +0000
Message-ID: <141813.c945015945@nixpkgs.nixlore.dev>
In-Reply-To: <141813@nixpkgs.nixlore.dev>
References: <141813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141813#issuecomment-945015945
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble to get it to work.
I can connect to the printer no problem, but when I'm trying to print, CUPS complains that "Filter failed". Looking at the logs, it seems that the culprit is:
`nixos cupsd[201371]: PID 202370 (/nix/store/l5cshmkxj1f176df55lhw0wq34w385hl-cups-progs/lib/cups/filter/brother_lpdwrapper_mfcj5320dw) stopped with status 1.`
I have no idea what to do. What should I try to do? I tried taking copying the layout from many other lpd derivations, but this is the best I managed to do.
(Also two  variations of the models appear during the configuration: "IPP Everywhere" and "CUPS (en)". This comment refers to the latter, with the former the error when printing is "Unable to locate printer "BRWACD1B86FE26C.local".")
