From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: simplify and document wifi setup
Date: Sat, 14 Aug 2021 20:04:34 +0000
Message-ID: <134030.c898953273@nixpkgs.nixlore.dev>
In-Reply-To: <134030@nixpkgs.nixlore.dev>
References: <134030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134030#issuecomment-898953273
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only applies to the minimal installer which doesn't have NetworkManager _if I understand correctly_. If you use the "graphical" installer, network manager is enabled and you can use `nmtui` which is far easier, being a terminal gui. I recall using `nmtui` when I didn't get a graphical session.
