From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long boot with devices with ":" in path
Date: Mon, 18 Dec 2023 22:18:18 +0000
Message-ID: <249836.c1861780734@nixpkgs.nixlore.dev>
In-Reply-To: <249836@nixpkgs.nixlore.dev>
References: <249836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249836#issuecomment-1861780734
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura I don't use bcachefs so I don't know what the `UUID=` mechanism is.

Is it safe to simply revert your patch to `waitDevice`?
