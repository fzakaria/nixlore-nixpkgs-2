From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: editorconfig enforcement for PR is counterproductive
Date: Sun, 02 May 2021 17:57:42 +0000
Message-ID: <121027.c830846693@nixpkgs.nixlore.dev>
In-Reply-To: <121027@nixpkgs.nixlore.dev>
References: <121027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121027#issuecomment-830846693
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the editorconfig job still necessary if nixpkgs-fmt is used? #120832 #121508

Yes, since nixpkgs-fmt only applies to .nix files. Nixpkgs isn't just .nix files, but also a whole bunch of scripts and other bits and bobs

(maybe we could disable the editorconfig job for `.nix` files specifically, I don't see the advantage of that tho)
