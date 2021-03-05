From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/croc: init
Date: Fri, 05 Mar 2021 15:48:49 +0000
Message-ID: <93629.c791504045@nixpkgs.nixlore.dev>
In-Reply-To: <93629@nixpkgs.nixlore.dev>
References: <93629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93629#issuecomment-791504045
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've notified upstream in https://github.com/schollz/croc/issues/335 about this hardening.

Also, I've just seen that there are new hardening options `ProtectProc=` and `ProcSubset=` available on `linux` >=5.8, and it looks like they could be hardened too with `ProtectProc=noaccess` and `ProcSubset=all` but I first have to test them on a >=5.8  (currently `linuxPackages = linuxPackages_5_4` in `master`).
