From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: rewrite using fhs-user-env approach
Date: Thu, 12 Nov 2020 09:42:30 +0000
Message-ID: <103156.c725964949@nixpkgs.nixlore.dev>
In-Reply-To: <103156@nixpkgs.nixlore.dev>
References: <103156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103156#issuecomment-725964949
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well this could also be extended to **not** use the built in auto-update mechanism and instead do updates in the start script if applicable. But if https://github.com/NixOS/nixpkgs/pull/103570 fixes the issue I will close this anyway. Might still be useful to pick up in the future tough, when mozilla decides to further "lock down" the browser, and remove the remaining methods of sideloading extensions.
