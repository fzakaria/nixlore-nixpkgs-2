From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace gnome-keyring ssh-agent by gcr
Date: Sun, 08 Dec 2024 19:26:22 +0000
Message-ID: <140824.c2526342687@nixpkgs.nixlore.dev>
In-Reply-To: <140824@nixpkgs.nixlore.dev>
References: <140824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140824#issuecomment-2526342687
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Luflosi @avitex
Building gnome-keyring's SSH agent is [disabled by default](https://gitlab.gnome.org/GNOME/gnome-keyring/-/commit/25c5a1982467802fa12c6852b03c57924553ba73) in v46.0. GCR v4 [includes the SSH agent](https://wiki.archlinux.org/title/GNOME/Keyring#SSH_keys).
Gnome-keyring was updated to 46.1 in [NixOS 24.05](https://github.com/NixOS/nixpkgs/commit/8a7a27a2a81ea1ecb664756cbf98cd1ba44f2e32), and it re-enabled gnome-keyring's SSH agent.

Edit: Sorry for the previously really broken grammar
