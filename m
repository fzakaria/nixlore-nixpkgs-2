From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg: black screen on boot with sddm (with xorg 1.20.11)
Date: Sun, 18 Apr 2021 21:55:42 +0000
Message-ID: <119822.c822068191@nixpkgs.nixlore.dev>
In-Reply-To: <119822@nixpkgs.nixlore.dev>
References: <119822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119822#issuecomment-822068191
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  This is not enabled by default because it is not officially supported by NVIDIA.

Yes, it's worked fine up until c7fba6a so it's a regression.

> Not a typo

c7fba6a4726c2e81abac9867bb7368b9c28a1f20 is the parent of d7f66d47c7d7674ebb64fbfe11f79a406524d4ff, which I already tested as noted in my original issue (the parent of which is 17efdfbbcafad4d63fb692ac7629064669054df6 which works as expected). The regression is due to the xorg bump in c7fba6a4726c2e81abac9867bb7368b9c28a1f20.
