From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 03 Feb 2021 23:22:31 +0000
Message-ID: <100655.c772895691@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-772895691
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm not sure how the patch you gave works and it doesn't cleanly apply. i can confirm that portal does not work with my changes, but rocket league does. adding `mesa.drivers` and `VK_ICD_FILENAMES` to `fhsenv.nix` does work.
