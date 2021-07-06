From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5 doesn't work on GNOME Wayland
Date: Tue, 06 Jul 2021 17:40:29 +0000
Message-ID: <129442.c874955793@nixpkgs.nixlore.dev>
In-Reply-To: <129442@nixpkgs.nixlore.dev>
References: <129442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-874955793
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you re-log in after enabling fcitx? It sets some environment variables and GNOME Shell will not see them until restarted, whereas terminal will source `profile` on startup, getting the latest enviromnent.
