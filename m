From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: set withTpm2Tss and withUserDb to true on musl
Date: Tue, 13 Sep 2022 09:29:21 +0000
Message-ID: <191030.c1245143938@nixpkgs.nixlore.dev>
In-Reply-To: <191030@nixpkgs.nixlore.dev>
References: <191030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191030#issuecomment-1245143938
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will conflict with https://github.com/NixOS/nixpkgs/pull/191032, or should be revisited after - should `withUtmp` be set to false if building for musl?
