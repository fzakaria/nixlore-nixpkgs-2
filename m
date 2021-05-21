From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.window-is-ready-remover: remove custom packaging and create alias
Date: Fri, 21 May 2021 22:48:08 +0000
Message-ID: <122921.c846298124@nixpkgs.nixlore.dev>
In-Reply-To: <122921@nixpkgs.nixlore.dev>
References: <122921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122921#issuecomment-846298124
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs master now contains the extension with the desired version, albeit under a different name (due to automatic packaging): `window-is-ready-notification-remover`. I think the best way forward is to replace the whole packaging with a simple alias. But I'd be fine with merging as is too, the cleanup is not urgent.
