From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pop: init at 0.1.0
Date: Mon, 17 Jul 2023 15:05:05 +0000
Message-ID: <243973.rc1265507907@nixpkgs.nixlore.dev>
In-Reply-To: <243973.rc1265506411@nixpkgs.nixlore.dev>
References: <243973@nixpkgs.nixlore.dev> <243973.rc1265506411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243973#discussion_r1265507907
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pop/default.nix b/pkgs/applications/misc/pop/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Send emails from your terminal";
> +    homepage = "https://github.com/charmbracelet/pop";
> +    changelog = "https://github.com/charmbracelet/pop/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ caarlos0 maaslalani ];

I hadn't noticed you'd already approved the change, sorry about the ping.
