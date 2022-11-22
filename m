From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nap: init at 0.1.1
Date: Tue, 22 Nov 2022 07:51:08 +0000
Message-ID: <202261.rc1028975065@nixpkgs.nixlore.dev>
In-Reply-To: <202261.patch.896198cd9f23@nixpkgs.nixlore.dev>
References: <202261@nixpkgs.nixlore.dev> <202261.patch.896198cd9f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202261#discussion_r1028975065
X-GitHub-Login: raphaelr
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

```suggestion
    maintainers = with lib.maintainers; [ phdcybersec ];
```
You need to add yourself to [maintainers/maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix), see the comment at the top there.
