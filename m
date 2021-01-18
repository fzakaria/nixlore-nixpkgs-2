From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] asdf-vm: init at 0.7.8, fn-cli: init at 0.5.99
Date: Mon, 18 Jan 2021 17:30:36 +0000
Message-ID: <92924.rc559715534@nixpkgs.nixlore.dev>
In-Reply-To: <92924.r570681937@nixpkgs.nixlore.dev>
References: <92924@nixpkgs.nixlore.dev> <92924.r570681937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92924#discussion_r559715534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fn-cli/default.nix b/pkgs/applications/networking/cluster/fn-cli/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "0wkxlr6dhrf802fv4qk4b4l2c6hdnyllb8jm03xjzcif3z78m7yk";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  excludedPackages = ["test"];
> +
> +  buildInputs = with pkgs; [

```suggestion
  buildInputs = [
```
