From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapraid: init
Date: Mon, 21 Jun 2021 00:18:47 +0000
Message-ID: <127245.c864636102@nixpkgs.nixlore.dev>
In-Reply-To: <127245@nixpkgs.nixlore.dev>
References: <127245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127245#issuecomment-864636102
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest push _should_ correct this. Fairly simple fix in the end: just preface the ReadWritePaths with `-` so `systemd` doesn't error if they don't exist.
