From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monai: init at 0.9.0
Date: Mon, 25 Jul 2022 18:43:02 +0000
Message-ID: <182263.c1194468921@nixpkgs.nixlore.dev>
In-Reply-To: <182263@nixpkgs.nixlore.dev>
References: <182263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182263#issuecomment-1194468921
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird -- it imports fine for me under `nix-shell`.  In your case it appears that `import torch` has failed, possibly because you're somehow picking up `lib/python3.9` libs, which seems wrong?
