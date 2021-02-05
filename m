From: "jeblad" <jeblad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AX200 Bluetooth doesn't work on NixOS
Date: Fri, 05 Feb 2021 04:19:11 +0000
Message-ID: <93452.c773776516@nixpkgs.nixlore.dev>
In-Reply-To: <93452@nixpkgs.nixlore.dev>
References: <93452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93452#issuecomment-773776516
X-GitHub-Login: jeblad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It drops down to 12M, which is USB1.1. Perhaps it is something with the routing, yet I find it unlikely. It can also be something implementation specific with xhci vs ohci, in perticular that ohci uses full-speed instead of high-speed.
