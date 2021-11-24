From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam fails to install on fresh build on nixos 21.05 and on nixos unstable
Date: Wed, 24 Nov 2021 04:29:19 +0000
Message-ID: <147075.c977523627@nixpkgs.nixlore.dev>
In-Reply-To: <147075@nixpkgs.nixlore.dev>
References: <147075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147075#issuecomment-977523627
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer , I just checked out nixpkgs to the same commit ( 263ef4cc414 ), and ran `nix-instantiate -A steam`, and I get the same result as you.  Trying to `nix-build -A steam`, however, still gives me the same failure.
https://pastebin.com/KpdhGSbd
