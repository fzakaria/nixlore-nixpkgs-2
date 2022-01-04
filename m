From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gvfs: fix libmtp udev package path for realz
Date: Tue, 04 Jan 2022 18:31:05 +0000
Message-ID: <153501.c1005068284@nixpkgs.nixlore.dev>
In-Reply-To: <153501@nixpkgs.nixlore.dev>
References: <153501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153501#issuecomment-1005068284
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding ` services.udev.packages = [ pkgs.libmtp.out ];` to my config made my phone appear in Nautilus but trying to open it, I get the following error:

> The peer-to-peer connection failed: The name :1.1646 was not provided by any .service files. Falling back to the session bus. Your application is probably missing --filesystem=xdg-run/gvfsd privileges.

(even after restarting `gvfs-daemon.service`)
