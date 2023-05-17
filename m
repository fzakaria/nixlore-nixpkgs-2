From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: add basic tests
Date: Wed, 17 May 2023 00:34:50 +0000
Message-ID: <232159.c1550524884@nixpkgs.nixlore.dev>
In-Reply-To: <232159@nixpkgs.nixlore.dev>
References: <232159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232159#issuecomment-1550524884
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It wasn't building before due to `~` not being writeable (which makes CPC mad, among other things); fixed by defining `$HOME`, `$XDG_DATA_DIR`, and `$XDG_CONFIG_DIR` as folders from the store.
