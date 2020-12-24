From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latte-dock: Error loading QML file GLIBC_2.32 not found on nixos-unstable
Date: Thu, 24 Dec 2020 06:33:42 +0000
Message-ID: <107318.c750769779@nixpkgs.nixlore.dev>
In-Reply-To: <107318@nixpkgs.nixlore.dev>
References: <107318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107318#issuecomment-750769779
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by clearing ~/.config/autostart/org.kde.latte-dock. Closing, but this has been a recurring issue (at least for me).
