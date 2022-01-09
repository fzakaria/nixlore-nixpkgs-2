From: "shanesveller" <shanesveller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gfold: init at 3.0.0
Date: Sun, 09 Jan 2022 12:36:37 +0000
Message-ID: <153893.rc780776183@nixpkgs.nixlore.dev>
In-Reply-To: <153893.rc780722340@nixpkgs.nixlore.dev>
References: <153893@nixpkgs.nixlore.dev> <153893.rc780722340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153893#discussion_r780776183
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gfold/default.nix b/pkgs/applications/version-management/git-and-tools/gfold/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "0ss6vfrc6h3jlh5qilh82psd3vdnfawf1wl4cf64mfm4hm9dda63";
> +  };
> +
> +  cargoSha256 = "09ywwgxm8l1p0jypp65zpqryjnb2g4gririf1dmqb9148dsj29x2";
> +
> +  meta = with lib; {
> +    description =
> +      "CLI tool to help keep track of your Git repositories, written in Rust";

Hi @AndersonTorres, thanks for the review. I've changed this with your suggestion at 9a536f4d09f6de919790224a156e110f3312a29b.

Just to help me adapt as a new contributor, was this feedback more oriented around the phrasing or the newline? I have my editor using `nixfmt` by default and `nixpkgs-fmt` instead didn't seem to propose any diffs on the previous version.
