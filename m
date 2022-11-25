From: "FossPrime" <FossPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_p11 broken in 22.11
Date: Fri, 25 Nov 2022 05:23:58 +0000
Message-ID: <202312.c1327033249@nixpkgs.nixlore.dev>
In-Reply-To: <202312@nixpkgs.nixlore.dev>
References: <202312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202312#issuecomment-1327033249
X-GitHub-Login: FossPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be whats causing my 22.11-beta19 install on an Alder Lake 12700H (no gpu) to not boot into GDM.

This is a pretty heinous issue that should be tested for. The graphical installer doesn't install Vim, WPA_Supplicant or anything useful for figuring out what went wrong, despite having Vim and WPA Supplicant available on the installation media/calamares.
