From: "maaslalani" <maaslalani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nap: init at 0.1.1
Date: Mon, 21 Nov 2022 23:08:18 +0000
Message-ID: <202261.rc1028596347@nixpkgs.nixlore.dev>
In-Reply-To: <202261.patch.896198cd9f23@nixpkgs.nixlore.dev>
References: <202261@nixpkgs.nixlore.dev> <202261.patch.896198cd9f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202261#discussion_r1028596347
X-GitHub-Login: maaslalani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nap/default.nix b/pkgs/development/tools/nap/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  excludedPackages = ".nap";
> +
> +  meta = {
> +    description = "Code snippets in your terminal 🛌";
> +    homepage = "https://github.com/maaslalani/nap";
> +    license = lib.licenses.mit;
> +    maintainers = [ "phdcybersec" ];

Feel free to add me as a maintainer here if you'd like :)
