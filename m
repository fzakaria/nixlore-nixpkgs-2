From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stunnel: Make free-form
Date: Tue, 22 Feb 2022 13:40:39 +0000
Message-ID: <152065.rc811956525@nixpkgs.nixlore.dev>
In-Reply-To: <152065.patch.0e857fc1d92a@nixpkgs.nixlore.dev>
References: <152065@nixpkgs.nixlore.dev> <152065.patch.0e857fc1d92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152065#discussion_r811956525
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stunnel.nix b/nixos/tests/stunnel.nix
> @@ -0,0 +1,123 @@
> [...]
> +    '';
> +  };
> +
> +  mutually-authenticated = makeTest {
> +    name = "mutually-authenticated-stunnel";
> +
> +    nodes = {
> +      clint = {

maybe make it more obvious that this is the client, eg.
```
# client
```
or rename it
