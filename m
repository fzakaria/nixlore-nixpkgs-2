From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `home-manager` NixOS module's `sharedModules` stopped supplying `pkgs` argument
Date: Fri, 08 Oct 2021 07:57:34 +0000
Message-ID: <140879.c938428418@nixpkgs.nixlore.dev>
In-Reply-To: <140879@nixpkgs.nixlore.dev>
References: <140879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140879#issuecomment-938428418
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the culprit commit is: https://github.com/NixOS/nixpkgs/commit/48293bd6b6b791b9af745e9b7b94a6856e279fa0 (associated PR https://github.com/NixOS/nixpkgs/pull/140284)
