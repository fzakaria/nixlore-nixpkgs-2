From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stuntman: init at 1.2.16
Date: Sun, 12 Sep 2021 05:22:14 +0000
Message-ID: <137449.rc706763764@nixpkgs.nixlore.dev>
In-Reply-To: <137449.patch.1d8bdf5389d4@nixpkgs.nixlore.dev>
References: <137449@nixpkgs.nixlore.dev> <137449.patch.1d8bdf5389d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137449#discussion_r706763764
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/stuntman/default.nix b/pkgs/tools/networking/stuntman/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "stuntman";
> +  version = "1.2.16";
> +  src = fetchFromGitHub {
> +    owner = "jselbie";
> +    repo = "stunserver";
> +    rev = "cfadf9c3836d5ae63a682913de24ba085df924f3";
> +    sha256 = "1gcx4zj44f0viddnn5klkmq0dgd29av5p06iyf9f1va4a3lk0cbg";
> +  };

```suggestion
  };

```
