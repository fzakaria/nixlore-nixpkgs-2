From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] black: add autophagy as maintainer
Date: Mon, 25 Oct 2021 10:34:46 +0000
Message-ID: <142844.rc735470729@nixpkgs.nixlore.dev>
In-Reply-To: <142844.patch.b4d6ef1c9423@nixpkgs.nixlore.dev>
References: <142844@nixpkgs.nixlore.dev> <142844.patch.b4d6ef1c9423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142844#discussion_r735470729
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1080,6 +1080,12 @@
> [...]
>      name = "Austin Butler";
>    };
> +  autophagy = {
> +    email = "mail@autophagy.io";
> +    github = "autophagy";
> +    githubId = 12958979;
> +    name = "Mika Naylor";
> +  };

Please put this in a separate commit with commit message `maintainers: add autophagy`.
