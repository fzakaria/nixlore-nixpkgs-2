From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-shell: Provide schema compiler path
Date: Fri, 11 Aug 2023 20:15:15 +0000
Message-ID: <247790.c1675316661@nixpkgs.nixlore.dev>
In-Reply-To: <247790@nixpkgs.nixlore.dev>
References: <247790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247790#issuecomment-1675316661
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds `glib.dev` to the GNOME Shell runtime closure but it is just 20 MiB increase to 1.9 GiB. Ideally, we would move `glib-compile-schemas` to a different output but that would need to go through staging.
