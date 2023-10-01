From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Sun, 01 Oct 2023 09:58:14 +0000
Message-ID: <255688.c1742027543@nixpkgs.nixlore.dev>
In-Reply-To: <255688@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#issuecomment-1742027543
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see you used the [`neofetch` expression](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/misc/neofetch/default.nix) as a base for this. It's fine to use other expressions as a reference, but you need to understand the changes you're making here. You have unused arguments, `makeFlags` that don't match your own upstream makefile, a `makeWrapper` input that you then never use (and you should!), and a bunch of other nitpicks. Please figure out what actually needs to be done to make _your_ software build and run.
