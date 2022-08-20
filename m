From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm-slick-greeter breaks my nixosConfiguration
Date: Sat, 20 Aug 2022 09:01:47 +0000
Message-ID: <187561.c1221262542@nixpkgs.nixlore.dev>
In-Reply-To: <187561@nixpkgs.nixlore.dev>
References: <187561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187561#issuecomment-1221262542
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 It looks like `nixos-unstable` doesn't have https://github.com/NixOS/nixpkgs/commit/29cb1c877c4b03ec4375d64aac019e5fc35c8c77, yet. So, when `master` goes to `nixos-unstable` then probably that breaking commit and https://github.com/NixOS/nixpkgs/commit/392c83491dcc21d17ab8ea1f809f8f7bd567a5a3 will land at the same time (atomically). I don't know if anyone else will experience my problem.
