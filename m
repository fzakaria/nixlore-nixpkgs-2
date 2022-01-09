From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gfold: init at 3.0.0
Date: Sun, 09 Jan 2022 14:38:55 +0000
Message-ID: <153893.rc780789871@nixpkgs.nixlore.dev>
In-Reply-To: <153893.rc780722340@nixpkgs.nixlore.dev>
References: <153893@nixpkgs.nixlore.dev> <153893.rc780722340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153893#discussion_r780789871
X-GitHub-Login: AndersonTorres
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

The newline, primarily. It is weird to look a `description` not in the same line.

I suggested the new phrasing because I thought that the old one would break the 80-column limit. I would even suggest to remove the `, written in Rust`, but I think it would be excessive.

No worries, this is mostly stylistical.
