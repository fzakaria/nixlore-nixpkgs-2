From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copy/move LaTeXML outside of perl-packages
Date: Sun, 04 Apr 2021 21:10:16 +0000
Message-ID: <117740.c813099714@nixpkgs.nixlore.dev>
In-Reply-To: <117740@nixpkgs.nixlore.dev>
References: <117740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117740#issuecomment-813099714
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should do anything towards fixing the use with nix-env. There are fine alternatives to address packages by their attribute paths. It should be fine to add a simple alias `latexml = perlPackages.latexml;`, but I feel like rolling any one-of-a-kind additional wrappers is not worth it.
