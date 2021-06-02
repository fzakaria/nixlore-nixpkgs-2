From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: 2.0.3 -> 2.2.1
Date: Wed, 02 Jun 2021 11:28:26 +0000
Message-ID: <125365.c852948494@nixpkgs.nixlore.dev>
In-Reply-To: <125365@nixpkgs.nixlore.dev>
References: <125365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125365#issuecomment-852948494
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've decided I wanna have a go at this myself, but this would be my first major contribution to nixpkgs and I'm not exactly sure how to go about everything, maybe you can help me?
So, I updated the version string and sha256, but a patch fails to apply. So next I tried to do `nix-shell -A flutter` at the root of my nixpkgs clone. As far as I understand that should drop me into an environment that's supposed to build the package so I can debug the build, but instead it just tries to build the package and fails. What do I do next? 😅
