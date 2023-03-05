From: "rengare" <rengare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oh-my-fish: omf-install fails
Date: Sun, 05 Mar 2023 12:11:14 +0000
Message-ID: <212158.c1455073856@nixpkgs.nixlore.dev>
In-Reply-To: <212158@nixpkgs.nixlore.dev>
References: <212158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212158#issuecomment-1455073856
X-GitHub-Login: rengare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

indeed, adding a `chmod +w -R ~/.local/share/omf`
fixes that
