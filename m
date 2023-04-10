From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.nonylene.dark-molokai-theme: init at 1.0.5
Date: Mon, 10 Apr 2023 15:25:37 +0000
Message-ID: <225583.rc1161817723@nixpkgs.nixlore.dev>
In-Reply-To: <225583.patch.ad3bc85ddb7b@nixpkgs.nixlore.dev>
References: <225583@nixpkgs.nixlore.dev> <225583.patch.ad3bc85ddb7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225583#discussion_r1161817723
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -850,6 +850,12 @@
> [...]
>      name = "Andrew Morsillo";
>    };
> +  amz-x = {
> +    email = "mail@amz-x.com";
> +    github = "amz-x";
> +    githubId = 18249234;
> +    name = "Christopher Crouse";
> +  };

Hi, can you please [put this in a separate commit](https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers) `maintainers: add amz-x` so there are exactly 2 commits in this PR?
