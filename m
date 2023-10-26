From: "greenm01" <greenm01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing from 22.11 to 23.05 has broken libGL
Date: Thu, 26 Oct 2023 23:05:49 +0000
Message-ID: <237938.c1782028556@nixpkgs.nixlore.dev>
In-Reply-To: <237938@nixpkgs.nixlore.dev>
References: <237938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237938#issuecomment-1782028556
X-GitHub-Login: greenm01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having this same issue with several opengl apps. As suggested in this thread, I did the following on my home-manager flake in ~/.config/home-manager

nix flake update
home-manager switch

Boom, problem solved! Thanks!
