From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bass: init at 1.0
Date: Wed, 16 Mar 2022 08:07:19 +0000
Message-ID: <164360.rc827724115@nixpkgs.nixlore.dev>
In-Reply-To: <164360.patch.8dfff66db728@nixpkgs.nixlore.dev>
References: <164360@nixpkgs.nixlore.dev> <164360.patch.8dfff66db728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164360#discussion_r827724115
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/bass.nix b/pkgs/shells/fish/plugins/bass.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  checkInputs = [ python3 ];
> +  checkPhase = ''
> +    make test
> +  '';
> +
> +  meta = with lib; {
> +    description = "Bass makes it easy to use utilities written for Bash in fish shell.";

```suggestion
    description = "Fish function making it easy to use utilities written for Bash in Fish shell";
```

See [Submitting Changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes).
