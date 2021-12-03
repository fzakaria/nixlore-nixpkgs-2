From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add 10ms delay to send_key
Date: Fri, 03 Dec 2021 18:13:03 +0000
Message-ID: <148491.c985727718@nixpkgs.nixlore.dev>
In-Reply-To: <148491@nixpkgs.nixlore.dev>
References: <148491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148491#issuecomment-985727718
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all keymap tests run successfully on x86_64 

`nix build -f ./nixos/tests/keymap.nix`

without patch
39s
with patch
39s
