From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixosTests: avoid some broken ones, fix some others
Date: Wed, 12 Oct 2022 08:59:49 +0000
Message-ID: <195505.rc993193873@nixpkgs.nixlore.dev>
In-Reply-To: <195505.rc993141707@nixpkgs.nixlore.dev>
References: <195505@nixpkgs.nixlore.dev> <195505.rc993141707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195505#discussion_r993193873
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vscodium.nix b/nixos/tests/vscodium.nix
> @@ -1,5 +1,6 @@
>  let
>    tests = {
> +    /*# times out after a couple hours

Yeah, turns out it was OCR failing to recognize text properly. Makes me wonder if we can somehow plug into the API that screen readers use instead, would be a lot more reliable methinks
