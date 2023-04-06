From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meraki-cli: init at 1.5.0
Date: Thu, 06 Apr 2023 18:50:02 +0000
Message-ID: <222266.rc1160145264@nixpkgs.nixlore.dev>
In-Reply-To: <222266.patch.2bac5de0f91d@nixpkgs.nixlore.dev>
References: <222266@nixpkgs.nixlore.dev> <222266.patch.2bac5de0f91d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222266#discussion_r1160145264
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/meraki-cli/default.nix b/pkgs/tools/admin/meraki-cli/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub { # We could use fetchFromPypi but it is missing files needed for tests to pass.
> +    rev = "cab0f5e9aa63709ece96ed445e73a951c736ba95";
> +    repo = "meraki-cli";
> +    owner = "PackeTsar";
> +    pname = "meraki_cli";
> +    inherit version;

```suggestion
```

There's not really a good reason to set these with `fetchFromGitHub` (I do wish `fetchFromGitHub` set a real name by default rather than `source` though)
