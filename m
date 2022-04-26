From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: always call sudo when not root
Date: Tue, 26 Apr 2022 22:06:37 +0000
Message-ID: <170501.c1110296995@nixpkgs.nixlore.dev>
In-Reply-To: <170501@nixpkgs.nixlore.dev>
References: <170501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170501#issuecomment-1110296995
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `ssh`ing as root, sudo should not be necessary.
