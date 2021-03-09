From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fishPlugins.fzf-fish: init at 5.6
Date: Tue, 09 Mar 2021 13:27:43 +0000
Message-ID: <115519.rc590367330@nixpkgs.nixlore.dev>
In-Reply-To: <115519.rc590358066@nixpkgs.nixlore.dev>
References: <115519@nixpkgs.nixlore.dev> <115519.rc590358066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115519#discussion_r590367330
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/clownfish.nix b/pkgs/shells/fish/plugins/clownfish.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "04xvikyrdm6yxh588vbpwvm04fas76pa7sigsaqrip7yh021xxab";
> +  };
> +
> +  meta = {
> +    description = "Mock the behaviour of a command";
> +    homepage = "https://github.com/IlanCosman/clownfish";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ pacien ];

Amended.
