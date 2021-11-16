From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: init at 2.19.1
Date: Tue, 16 Nov 2021 17:47:10 +0000
Message-ID: <144306.c970514854@nixpkgs.nixlore.dev>
In-Reply-To: <144306@nixpkgs.nixlore.dev>
References: <144306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144306#issuecomment-970514854
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Not really sure if I qualify as a maintainer here :-). I don't have much knowledge about Perl.

I tried to `nixpkgs-review` this PR, but it pulls in 2000 packages, no idea why (it seems it builds the complete `octave` stack?). So I stopped. I ran it on `nixos-unstable`.

Further, I cannot find the `dev` attribute of `pkgs.graphicsmagic` in my local `nixos-unstable` checkout. Am I missing something?
