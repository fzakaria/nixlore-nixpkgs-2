From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd-ssh: permissions for key are too open
Date: Thu, 25 Jun 2020 16:24:02 +0000
Message-ID: <91486.c649672712@nixpkgs.nixlore.dev>
In-Reply-To: <91486@nixpkgs.nixlore.dev>
References: <91486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91486#issuecomment-649672712
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I walked around this problem by first switch to `nixos-20.03` for the server installation (which uses the dropbear initrd ssh), and then switch back to `nixos-unstable` after the installation is finished. It looks like the problem only affects `nixos-install`. Can't reproduce it during normal operations.
