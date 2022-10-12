From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixosTests: avoid some broken ones, fix some others
Date: Wed, 12 Oct 2022 08:19:40 +0000
Message-ID: <195505.rc993141707@nixpkgs.nixlore.dev>
In-Reply-To: <195505@nixpkgs.nixlore.dev>
References: <195505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195505#discussion_r993141707
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vscodium.nix b/nixos/tests/vscodium.nix
> @@ -1,5 +1,6 @@
>  let
>    tests = {
> +    /*# times out after a couple hours

@Synthetica9 I believe you contributed the wayland part of the test. Can you have a look whether you can fix it?
