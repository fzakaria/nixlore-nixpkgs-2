From: "ralph-amissah" <ralph-amissah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Dlang update
Date: Tue, 16 Mar 2021 14:11:10 +0000
Message-ID: <115265.c800290016@nixpkgs.nixlore.dev>
In-Reply-To: <115265@nixpkgs.nixlore.dev>
References: <115265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115265#issuecomment-800290016
X-GitHub-Login: ralph-amissah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could someone with privileges please merge the patch so nixpkgs once again has a working D toolchain.

While some issues may remain this PR fixes ldc and dmd compiler and the languages build tool dub, it also switches the default compiler to ldc which there appears also to be preferred default by others. (none of the applications that depend on D can currently build without it, and it does not break anything that is not already broken). Thank you.

I understand why this patch contains so many elements; much was broken it would be good though if in future there could be some agreement to

- keep the compilers working (we have had a situation where all were down so to speak (i.e. broken in nixpkgs), and this PR brings a couple back up)
- keep the D community build tool dub working (this PR brings that back up)
- keep the compilers up to date, post each new version as it is released

- file separately any issues related to applications that break if happens  (this PR sorts out a number of them that are otherwise broken in nixpkgs)

@ThomasMader thank you for this pr and @lionello thank you for your efforts still hoping to see dub2nix enter nixpkgs

@PetarKirov thank you, your suggestions are worthwhile and should be kept in mind for subsequent iterations. Perhaps it would be possible now to reserve as you suggest in your P.S. the dc package name: "P.S. I see that the dc package name is not taken, so we could set it to point to ldc as the current D compiler."

@SuperSandro2000 thanks for everything so far.  @i077 you are not forgotten :-) thanks
