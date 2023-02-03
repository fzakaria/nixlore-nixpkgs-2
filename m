From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] multipass: init at 1.11.0
Date: Fri, 03 Feb 2023 14:52:12 +0000
Message-ID: <214193.rc1095888485@nixpkgs.nixlore.dev>
In-Reply-To: <214193.patch.978259361b72@nixpkgs.nixlore.dev>
References: <214193@nixpkgs.nixlore.dev> <214193.patch.978259361b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214193#discussion_r1095888485
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/multipass.nix b/nixos/tests/multipass.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +in
> +{
> +  name = "multipass";
> +
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ jnsgruk ];
> +  };

```suggestion
  meta.maintainers = [ lib.maintainers.jnsgruk ];
```
