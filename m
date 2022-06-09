From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sso-cli: init at 1.9.2
Date: Thu, 09 Jun 2022 13:08:27 +0000
Message-ID: <176447.rc893481400@nixpkgs.nixlore.dev>
In-Reply-To: <176447.patch.d4f419a1103d@nixpkgs.nixlore.dev>
References: <176447@nixpkgs.nixlore.dev> <176447.patch.d4f419a1103d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176447#discussion_r893481400
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3105,6 +3105,12 @@
> [...]
>      name = "Devin Singh";
>    };
> +  devusb = {
> +    email = "mhelton@devusb.us";
> +    github = "devusb";
> +    githubId = 4951663;
> +    name = "Morgan Helton";
> +  };

Please put this in a [separate commit](https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers) `maintainers: add devusb` so there are exactly 2 commits in this PR.
