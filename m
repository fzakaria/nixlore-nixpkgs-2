From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] owmods-cli: 0.11.2 -> 0.11.3
Date: Wed, 08 Nov 2023 15:07:02 +0000
Message-ID: <257373.c1802076995@nixpkgs.nixlore.dev>
In-Reply-To: <257373@nixpkgs.nixlore.dev>
References: <257373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257373#issuecomment-1802076995
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also try `passthru.updateScript = nix-update-script { };`, it should be able to automatically handle the lockfile.
