From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg: Gnome3 pinentry fails
Date: Fri, 28 May 2021 10:10:43 +0000
Message-ID: <112914.c850310537@nixpkgs.nixlore.dev>
In-Reply-To: <112914@nixpkgs.nixlore.dev>
References: <112914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112914#issuecomment-850310537
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have `services.gnome.gnome-keyring.enable = true`? We should probably enable it automatically with gnome3 flavour of pinentry.
