From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.window-is-ready-remover: remove custom packaging and create alias
Date: Sun, 30 May 2021 00:53:45 +0000
Message-ID: <122921.c850921026@nixpkgs.nixlore.dev>
In-Reply-To: <122921@nixpkgs.nixlore.dev>
References: <122921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122921#issuecomment-850921026
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs master now contains the extension with the desired version, albeit under a different name (due to automatic packaging): `window-is-ready-notification-remover`. I think the best way forward is to replace the whole packaging with a simple alias. But I'd be fine with merging as is too, the cleanup is not urgent.

I agree with removing and adding a alias but that should be fixed with #124315.
