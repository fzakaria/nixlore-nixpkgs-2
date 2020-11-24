From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.*: unbreak glirc/matterhorn/QuickCheck/etc
Date: Tue, 24 Nov 2020 21:08:06 +0000
Message-ID: <104770.rc529878425@nixpkgs.nixlore.dev>
In-Reply-To: <104770.rc529580398@nixpkgs.nixlore.dev>
References: <104770@nixpkgs.nixlore.dev> <104770.rc529580398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104770#discussion_r529878425
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -826,6 +832,17 @@ self: super: {
> [...]
> +    buildTools = [
> +      (super.callHackageDirect
> +        {
> +          pkg = "happy";
> +          ver = "1.19.12";
> +          sha256 = "0n1ri85hf1h9q5pwvfnddc79ahr9bk7hz8kirzrlyb81qzc3lpc9";
> +        }
> +        { })

I clicked over to your repo to file an issue after my last comment here and I had a notification :rofl: :smile: @cdepillabout like I said glguy is on point! :heart:
