From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea: add m2_home and m2 variable
Date: Sat, 20 Nov 2021 16:30:11 +0000
Message-ID: <141142.c974675194@nixpkgs.nixlore.dev>
In-Reply-To: <141142@nixpkgs.nixlore.dev>
References: <141142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141142#issuecomment-974675194
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I've added an `extraWrapperArgs` variable but I'm not sure if this should also be handled in the same way, since this is in the `postFixup` stage:
https://github.com/NixOS/nixpkgs/blob/493e2788604078cd670e381ed9444ac8d498c00e/pkgs/applications/editors/jetbrains/default.nix#L49-L50

cc: @AndersonTorres

---

Edit: cc: @edwtjo
