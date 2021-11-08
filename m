From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] srain: init at 1.3.0
Date: Mon, 08 Nov 2021 02:37:18 +0000
Message-ID: <144992.rc744369921@nixpkgs.nixlore.dev>
In-Reply-To: <144992.patch.74c2e14eba8c@nixpkgs.nixlore.dev>
References: <144992@nixpkgs.nixlore.dev> <144992.patch.74c2e14eba8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144992#discussion_r744369921
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9560,6 +9560,12 @@
> [...]
>      name = "Alexey Kutepov";
>    };
> +  rewine = {
> +    email = "lhongxu@outlook.com";
> +    github = "wineee";
> +    githubId = 22803888;
> +    name = "Lu Hongxu";
> +  };

It will be nice to [put this in a separate commit](https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers), so exactly 2 commits should be presented in this PR:

- `maintainers: add rewine` for the `maintainers/maintainer-list.nix` edit
- `srain: init at 1.3.0` for the package addition
