From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.[psautohint, afdko]: disable slow & failing tests
Date: Thu, 10 Dec 2020 14:01:55 +0000
Message-ID: <106464.c742539170@nixpkgs.nixlore.dev>
In-Reply-To: <106464@nixpkgs.nixlore.dev>
References: <106464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106464#issuecomment-742539170
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann I'm working on bringing up a Raspberry Pi 4 on NixOS, and the default fonts include ``noto-color-emoji``, and ``pythonPackages.psautohint`` somehow needs recompiled for the Raspberry Pi kernel (since that hasn't been transitioned yet to mainline Linux :shrug:). I didn't work out the exact dependencies. After this PR, I actually just ended up disabling ``noto-fonts-emoji`` b/c that took a VERY long time to build when cross-compiling.
