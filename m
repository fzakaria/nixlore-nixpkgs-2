From: "koppor" <koppor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome SIGTRAP when a window is moved in the activities view
Date: Tue, 07 May 2024 07:54:21 +0000
Message-ID: <234408.c2097676246@nixpkgs.nixlore.dev>
In-Reply-To: <234408@nixpkgs.nixlore.dev>
References: <234408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234408#issuecomment-2097676246
X-GitHub-Login: koppor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also happens here with kind of standard setup. As of today, Gnome doesn't start . I put "gtk = {enable = false};" into home.nix, but did not help.

**Update** Fix provided at https://github.com/NixOS/nixpkgs/issues/140505#issuecomment-1637341617
