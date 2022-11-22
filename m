From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Tue, 22 Nov 2022 16:23:52 +0000
Message-ID: <195606.c1323931333@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1323931333
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, both darwin archs failed here:

x86_64: https://logs.nix.ci/?key=nixos/nixpkgs.195606&attempt_id=0c5c9341-6f46-4abf-acfb-a3b6655cb6f8 (build)

aarch64: https://logs.nix.ci/?key=nixos/nixpkgs.195606&attempt_id=8390320c-bd55-417b-9258-9c32e765256a (specs but also many `was built for newer macOS version (12.0) than being linked (11.0)` warnings)
