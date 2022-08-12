From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Udev keyboard remapping: ExtraHwdb does not work anymore?
Date: Fri, 12 Aug 2022 20:51:29 +0000
Message-ID: <182966.c1213511293@nixpkgs.nixlore.dev>
In-Reply-To: <182966@nixpkgs.nixlore.dev>
References: <182966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182966#issuecomment-1213511293
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Awan yes, you are right! My problem was that I checked `/dev/input/event5` instead of `/dev/input/event4` because my mouse provided extra hardware buttons and I didn't notice that. I even disregarded my gut feeling that my mouse response has changed.:facepalm:

Still, this might be cosmetic issue?

Offtopic: @Awan , you might want to check [kmonad](https://github.com/kmonad/kmonad) for your keyboard configuration, it is much more flexible then plain udev rules.
