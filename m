From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pika-backup: fix build with meson 0.61
Date: Thu, 24 Mar 2022 09:05:50 +0000
Message-ID: <165580.c1077395129@nixpkgs.nixlore.dev>
In-Reply-To: <165580@nixpkgs.nixlore.dev>
References: <165580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165580#issuecomment-1077395129
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://logs.nix.ci/?key=nixos/nixpkgs.165580&attempt_id=be810ee1-078f-4504-b53d-33a8832c38ed

darwin failure is not related. package is missing meta.platforms and zbus v1.9.1 is linux-specific
https://docs.rs/zbus/1.9.1/zbus/index.html#fnref1
https://gitlab.gnome.org/World/pika-backup/-/blob/v0.3.5/Cargo.lock#L1943
