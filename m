From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Isabelle: 2020 -> 2021
Date: Mon, 19 Jul 2021 10:06:30 +0000
Message-ID: <130583.c882421130@nixpkgs.nixlore.dev>
In-Reply-To: <130583@nixpkgs.nixlore.dev>
References: <130583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130583#issuecomment-882421130
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now added a .desktop entry for isabelle too. The file is generated and placed correctly, but I am fairly new to nixos, so I don't know how to test that it is correct. It does not show up in my rofi when running `nix-build -A isabelle`

EDIT: Figured it out, simply use nix-env to install the path from the store. The desktop file does indeed work as expected
