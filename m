From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: reimplement secrets using ext_password_backend
Date: Fri, 26 Aug 2022 02:32:11 +0000
Message-ID: <180872.c1227976542@nixpkgs.nixlore.dev>
In-Reply-To: <180872@nixpkgs.nixlore.dev>
References: <180872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180872#issuecomment-1227976542
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work with WPA3 SAE passwords either.

I have written patches to fix both of these issues, which I'll try to get feedback on upstream:
* https://github.com/lopsided98/hostap/commit/023c17659786fe381312f154cf06663f1cb3607c
* https://github.com/lopsided98/hostap/commit/57e2d036cdb5e19166746cdfa17cf3f8863664a7
