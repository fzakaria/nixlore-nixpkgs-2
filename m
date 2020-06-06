From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromiumBeta and chromiumDev are broken on master, chromiumBeta broken on 20.03
Date: Sat, 06 Jun 2020 11:38:00 +0000
Message-ID: <89615.c640045069@nixpkgs.nixlore.dev>
In-Reply-To: <89615@nixpkgs.nixlore.dev>
References: <89615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89615#issuecomment-640045069
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to understand `pkgs/applications/networking/browsers/chromium/update.nix` to see what URL is pointing to `sha256bin64`, but failed. I opened https://github.com/NixOS/nixpkgs/issues/89635, but for now I can't fix that hash to unbreak `chromiumBeta`.
