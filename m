From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: support unlocking in systemd-based stage1
Date: Mon, 02 Oct 2023 17:57:02 +0000
Message-ID: <249556.c1743487893@nixpkgs.nixlore.dev>
In-Reply-To: <249556@nixpkgs.nixlore.dev>
References: <249556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249556#issuecomment-1743487893
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann I am sorry, I found out that the unlocking unit was actually not generated on my setup, which was due to the way I was patching nixpkgs. After a second trial, I can confirm this is working on my `x86_64-linux` laptop :)
