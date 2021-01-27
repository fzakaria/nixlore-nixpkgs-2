From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard client unstoppable?
Date: Wed, 27 Jan 2021 01:48:29 +0000
Message-ID: <110559.c767953222@nixpkgs.nixlore.dev>
In-Reply-To: <110559@nixpkgs.nixlore.dev>
References: <110559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110559#issuecomment-767953222
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd.services."wireguard-wg0".wantedBy = lib.mkForce [ ];` should work. (Replace `wg0` with your interface name.)
