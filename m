From: "Awan" <Awan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Udev keyboard remapping: ExtraHwdb does not work anymore?
Date: Fri, 12 Aug 2022 21:00:16 +0000
Message-ID: <182966.c1213516490@nixpkgs.nixlore.dev>
In-Reply-To: <182966@nixpkgs.nixlore.dev>
References: <182966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182966#issuecomment-1213516490
X-GitHub-Login: Awan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been using many tools previously. You can check them in my old dotfiles [repo](https://github.com/Awan/cfg.git) but all those tools are somehow not useful. Like some tools are only working in X. So if you go to wayland, you have to find and configure another one. I like the way how nixos implements it. It even works in ttys...

On 12/08, PanAeon wrote:
***@***.*** yes, you are right! My problem was that I checked `/dev/input/event5` instead of `/dev/input/event5` because my mouse provided extra hardware buttons and I didn't notice that. I even disregarded my gut feeling that my mouse response has changed.:facepalm:
>
>Still, this might be cosmetic issue?
>
>Offtopic: @Awan , you might want to check htps://github.com/kmonad/kmonad for your keyboard configuration, it is much more flexible then plain udev rules.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/182966#issuecomment-1213511293
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>


Abdullah Khabir

Cyber Security Analyst

https://abdullah.today

C20F 2707 3025 2569 BAC5
534B 7820 6670 C19D 1580
