From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ianny: init at 1.0.0beta.1
Date: Sat, 27 Jan 2024 13:28:53 +0000
Message-ID: <256173.rc1468469587@nixpkgs.nixlore.dev>
In-Reply-To: <256173.patch.b87f47a25c1c@nixpkgs.nixlore.dev>
References: <256173@nixpkgs.nixlore.dev> <256173.patch.b87f47a25c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256173#discussion_r1468469587
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ia/ianny/package.nix b/pkgs/by-name/ia/ianny/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  meta = with lib; {
> +    description = "Desktop utility that helps preventing repetitive strain injuries by keeping track of usage patterns and periodically informing the user to take breaks.";
> +    homepage = "https://github.com/zefr0x/ianny";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ max-amb ];
> +    mainProgram = "ianny";
> +  };

Could you please sort meta attributes alphabetically?
