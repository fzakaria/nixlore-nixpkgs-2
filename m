From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config needs to use acpilight for the Framework Laptop
Date: Fri, 16 Oct 2026 20:08:19 +0000
Message-ID: <171093.c6223758655@nixpkgs.nixlore.dev>
In-Reply-To: <171093@nixpkgs.nixlore.dev>
References: <171093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171093#issuecomment-6223758655
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe this is necessary anymore. At least, on my 13th-gen Intel Framework 13, I don't need anything special in my config for controlling the brightness of the display to work. I also don't see anything in Nixpkgs to set hardware.acpilight.enable with nixos-generate-config. With that in mind, I'm closing this issue.
