From: "elikoga" <elikoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware is really big
Date: Tue, 25 Feb 2025 19:06:07 +0000
Message-ID: <148197.c2683009802@nixpkgs.nixlore.dev>
In-Reply-To: <148197@nixpkgs.nixlore.dev>
References: <148197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148197#issuecomment-2683009802
X-GitHub-Login: elikoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was encountering 
https://github.com/nix-community/raspberry-pi-nix/blob/4f6706677c4adeca591ada531fc4d7b7b68c0414/overlays/default.nix#L80-L83

which will probably become a directed `compressFirmware = false;` overlay for the right package.
