From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doas-sudo-shim: init at 0.1.1
Date: Sun, 09 Apr 2023 09:24:57 +0000
Message-ID: <224487.rc1161254272@nixpkgs.nixlore.dev>
In-Reply-To: <224487.rc1161180165@nixpkgs.nixlore.dev>
References: <224487@nixpkgs.nixlore.dev> <224487.rc1161180165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224487#discussion_r1161254272
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doas-sudo-shim/default.nix b/pkgs/tools/security/doas-sudo-shim/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    license = licenses.isc;
> +    mainProgram = "sudo";
> +    maintainers = with maintainers; [ dsuetin ];
> +    platforms = [
> +      "aarch64-linux"
> +      "x86_64-linux"
> +      "i686-linux"
> +    ];

Done
