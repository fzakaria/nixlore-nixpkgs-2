From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crater: init at 6.0.6
Date: Sat, 12 Nov 2022 03:29:17 +0000
Message-ID: <200379.rc1020668242@nixpkgs.nixlore.dev>
In-Reply-To: <200379.patch.773cd7866e16@nixpkgs.nixlore.dev>
References: <200379@nixpkgs.nixlore.dev> <200379.patch.773cd7866e16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200379#discussion_r1020668242
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/crater.nix b/nixos/tests/crater.nix
> @@ -0,0 +1,41 @@
> +import ./make-test-python.nix ({ pkgs, ... }: {
> +  name = "crater";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ matthewcroughan onny ];

Again, likely that @MatthewCroughan doesn't want his name here.
