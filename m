From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Sat, 03 Sep 2022 17:06:57 +0000
Message-ID: <187960.rc962181874@nixpkgs.nixlore.dev>
In-Reply-To: <187960.patch.1abe038db935@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev> <187960.patch.1abe038db935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960#discussion_r962181874
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
> @@ -0,0 +1,108 @@
> [...]
> +buildFHSUserEnv {
> +  name = "heroic";
> +
> +  runScript = "heroic";
> +
> +  targetPkgs = pkgs: with pkgs; [
> +    heroic-unwrapped
> +

Can you please remove this extra line? With that, I can throw the approve for this PR.
