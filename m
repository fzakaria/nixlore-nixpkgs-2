From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-themes-extra: Make gtk2 dependency optional
Date: Mon, 20 Dec 2021 01:08:21 +0000
Message-ID: <151290.c997506432@nixpkgs.nixlore.dev>
In-Reply-To: <151290@nixpkgs.nixlore.dev>
References: <151290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151290#issuecomment-997506432
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, either lightdm uses GTK 2 and then it will need GTK 2 support, or it uses GTK 3 and it will not need `gnome-themes-extra`.
