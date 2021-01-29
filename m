From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deja-dup: add dconf
Date: Fri, 29 Jan 2021 12:39:19 +0000
Message-ID: <111123.c769781637@nixpkgs.nixlore.dev>
In-Reply-To: <111123@nixpkgs.nixlore.dev>
References: <111123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111123#issuecomment-769781637
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you need a dconf daemon but adding `dconf` library to `buildInputs` will not enable the daemon. See https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-settings or https://github.com/NixOS/nixpkgs/issues/42433#issuecomment-419614845.
