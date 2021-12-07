From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Restart systemd when system.conf is changed
Date: Tue, 07 Dec 2021 13:35:11 +0000
Message-ID: <149342.c987931682@nixpkgs.nixlore.dev>
In-Reply-To: <149342@nixpkgs.nixlore.dev>
References: <149342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149342#issuecomment-987931682
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Umm that might be an issue here because I can't tell if the store paths these paths are referring to are different

Yes you're right, that would be a problem. The previous approach would be better in that case.
