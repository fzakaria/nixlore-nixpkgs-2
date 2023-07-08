From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11/display-managers: don't touch graphical-session.target in xsession-wrapper
Date: Sat, 08 Jul 2023 15:00:43 +0000
Message-ID: <233981.c1627370849@nixpkgs.nixlore.dev>
In-Reply-To: <233981@nixpkgs.nixlore.dev>
References: <233981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233981#issuecomment-1627370849
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, we do not actually use systemd code path for Budgie, Pantheon and GNOME Flashback yet, only for GNOME Shell: https://github.com/NixOS/nixpkgs/issues/228946
