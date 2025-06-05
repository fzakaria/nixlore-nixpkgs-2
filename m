From: "BlackPhlox" <BlackPhlox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 05 Jun 2025 11:11:28 +0000
Message-ID: <216245.c2943763600@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-2943763600
X-GitHub-Login: BlackPhlox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That would only work on systems with nvidia. I only have an AMD iGPU. Can anyone else not on nvidia confirm the issue?

I'm on a AMD iGPU as well and just ran `sudo -E howdy test` after adding the [config setup](https://github.com/boltgolt/howdy/blob/master/howdy/src/config.ini) and it doesn't hang for me.

Spec:
CPU: AMD Ryzen 7 7735HS (16) @ 4.83 GHz
GPU: AMD Radeon 680M [Integrated]
