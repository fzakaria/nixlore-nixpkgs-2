From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: wayland support
Date: Sat, 04 Mar 2023 16:57:44 +0000
Message-ID: <219242.c1454803598@nixpkgs.nixlore.dev>
In-Reply-To: <219242@nixpkgs.nixlore.dev>
References: <219242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219242#issuecomment-1454803598
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This [breaks the darwin build](https://logs.nix.ci/?key=nixos/nixpkgs.219242&attempt_id=734f8922-5ed4-48e9-b5a2-a09051b5aa5c), qtwayland doesn't work on darwin. Fixing it in https://github.com/NixOS/nixpkgs/pull/219480.
