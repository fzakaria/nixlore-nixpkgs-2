From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/users+nixos/lightdm: fixed users starting at 1000, and system users below 1000
Date: Sun, 02 Jan 2022 22:55:07 +0000
Message-ID: <153127.c1003788076@nixpkgs.nixlore.dev>
In-Reply-To: <153127@nixpkgs.nixlore.dev>
References: <153127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153127#issuecomment-1003788076
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For lightdm, this does not seem to work: 
![20220102_230931.jpg](https://user-images.githubusercontent.com/15657735/147891515-d0326d22-40da-4a1e-b87a-7d98d7786e9c.jpg)
jupyter has uid 997 and nix-ssh has uid 995, yet here they are. They also do not belong to group 100.

Lightdm mentions that user lists can also come from AccountsService if it's enabled. Could that be why?
