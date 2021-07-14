From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] layan-gtk-theme: init at 2021-06-30
Date: Wed, 14 Jul 2021 00:22:18 +0000
Message-ID: <130064.c879488792@nixpkgs.nixlore.dev>
In-Reply-To: <130064@nixpkgs.nixlore.dev>
References: <130064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130064#issuecomment-879488792
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `name` env variable will affect the `install.sh` script, so I unset it before install.
see https://github.com/vinceliuice/Layan-gtk-theme/blob/2021-06-30/install.sh#L189
