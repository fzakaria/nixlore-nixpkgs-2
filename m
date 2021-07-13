From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k0sctl: init at 0.9.0
Date: Tue, 13 Jul 2021 07:58:02 +0000
Message-ID: <130060.rc668519932@nixpkgs.nixlore.dev>
In-Reply-To: <130060.patch.c45c6acbfe0e@nixpkgs.nixlore.dev>
References: <130060@nixpkgs.nixlore.dev> <130060.patch.c45c6acbfe0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130060#discussion_r668519932
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7530,6 +7530,12 @@
> [...]
>      name = "Philipp Eder";
>    };
> +  nickcao = {
> +    name = "Nick Cao";
> +    email = "nickcao@nichi.co";
> +    github = "NickCao";
> +    githubId = 15247171;
> +  };

This should be in a seperate commit with the message `maintainers: add <name>`. Make sure that the commit comes before the package.
