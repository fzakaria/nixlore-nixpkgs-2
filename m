From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: enable dconf by default
Date: Thu, 06 Apr 2023 18:37:12 +0000
Message-ID: <196017.c1499467548@nixpkgs.nixlore.dev>
In-Reply-To: <196017@nixpkgs.nixlore.dev>
References: <196017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196017#issuecomment-1499467548
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plasma 5.27.4 is causing issues that didn't exist on 5.27.3.
For example, Firefox's title bar's icons are bigger than they should be (and blurry as a result), regardless of `dconf`.
I tested on a fresh user, it's not my configuration.

Let's wait for that to be fixed.

(Right side of the image)
![image](https://user-images.githubusercontent.com/40663462/230466042-b2bb54c1-c285-4c56-818f-4bb740fc067f.png)
