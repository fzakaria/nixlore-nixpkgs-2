From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.*: unbreak glirc/matterhorn/QuickCheck/etc
Date: Tue, 24 Nov 2020 21:03:49 +0000
Message-ID: <104770.rc529876173@nixpkgs.nixlore.dev>
In-Reply-To: <104770.rc529578008@nixpkgs.nixlore.dev>
References: <104770@nixpkgs.nixlore.dev> <104770.rc529578008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104770#discussion_r529876173
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -324,6 +325,7 @@ self: super: {
>    http-link-header = dontCheck super.http-link-header; # non deterministic failure https://hydra.nixos.org/build/75041105
>    ihaskell = dontCheck super.ihaskell;
>    influxdb = dontCheck super.influxdb;
> +  irc-core = doJailbreak super.irc-core;

[found your comment](https://github.com/NixOS/nixpkgs/pull/92618#discussion_r451303303)

btw here's one of the haskell stickers that I painted
![](https://mostlyabsurd.com/pieces/images/2019-12-11-trans-haskell-1.jpg)
and NixOS
![](https://user-images.githubusercontent.com/35715/100150004-e2cd2780-2e96-11eb-8854-c18163dc4f05.png)
I'm giving like at least 144 away (but so far there are a lot more stickers than there are people to give them...) :cry:  (they're really cool and take a long time and, well, they aren't cheap lol. but people really like them) Everyone here does so much good (unpaid, often underappreciated) work that it's the least I can do (it's all explained in the blog...)

@peti you can have some too even though you seem to make most of the commits that make me fix them :stuck_out_tongue_winking_eye: but I don't think it'd work much at all without you so you have that in your favor :wink: 

really anyone that wants one just lmk
