From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5 doesn't work on GNOME Wayland
Date: Thu, 17 Feb 2022 08:11:37 +0000
Message-ID: <129442.c1042677999@nixpkgs.nixlore.dev>
In-Reply-To: <129442@nixpkgs.nixlore.dev>
References: <129442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-1042677999
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


You should search mozc instead of japanese, because the name of mozc
doesn't involve japanese. By the way, you may also uncheck "Only Show
Current Language".

Sage Hane ***@***.***> writes:

> Sorry if this is entirely a different issue (it probably is), but I can't even figure out how to get fcitx5 to recognize fcitx5-mozc.
> Using fcitx5-configtools doesn't even show mozc for me:
>
> image
>
> I do have the following, so I don't quite get how this could happen.
>
> {
>   i18n.inputMethod = {
>     enabled = "fcitx5";
>     fcitx5.addons = with pkgs; [ fcitx5-mozc ];
>   };
> }
>
> I'm on:
>
> $ nixos-version
> 22.05pre352272.c5051e2b5fe (Quokka)
>
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> Triage notifications on the go with GitHub Mobile for iOS or Android. 
> You are receiving this because you were mentioned.
