From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: add missing lib inputs
Date: Wed, 03 Mar 2021 17:49:02 +0000
Message-ID: <114290.c789931116@nixpkgs.nixlore.dev>
In-Reply-To: <114290@nixpkgs.nixlore.dev>
References: <114290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114290#issuecomment-789931116
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sold on the beets changes to be honest. I'd prefer if we didn't add the plugins attrset to the pkgs top-level, and instead kept it in `beets.passthru.plugins`.

I'm not willing to die on this hill though, if others feel strongly.
