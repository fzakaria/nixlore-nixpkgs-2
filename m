From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running waydroid
Date: Sat, 11 Dec 2021 01:24:25 +0000
Message-ID: <147596.c991402636@nixpkgs.nixlore.dev>
In-Reply-To: <147596@nixpkgs.nixlore.dev>
References: <147596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147596#issuecomment-991402636
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, you can `sudo install -d -g root -o root -m 0755 /var/lib/misc`. That directory is generally created by the networkmanager module using systemd-tmpfiles.
