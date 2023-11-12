From: "danjujan" <danjujan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pineflash: init at 0.5.4
Date: Sun, 12 Nov 2023 20:00:25 +0000
Message-ID: <243312.c1807224061@nixpkgs.nixlore.dev>
In-Reply-To: <243312@nixpkgs.nixlore.dev>
References: <243312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243312#issuecomment-1807224061
X-GitHub-Login: danjujan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine for me on Arch Linux with home-manager in a Gnome wayland session. I don't have a NixOS system to test this on at the moment. Maybe @Luflosi can help?
The error comes from these lines https://github.com/Spagett1/PineFlash/blob/d3527083b716979a6211ffc0395403de23c99b75/src/.main.rs.rustfmt#L526C1-L532C85. Maybe a missing dependency that causes `eframe::run_native` to fail?
