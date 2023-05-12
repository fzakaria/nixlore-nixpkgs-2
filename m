From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-bt: 1.0 -> unstable-2023-02-16, build with openssl 3.0
Date: Fri, 12 May 2023 19:25:30 +0000
Message-ID: <231517.rc1192727539@nixpkgs.nixlore.dev>
In-Reply-To: <231517.patch.d05b99995b6a@nixpkgs.nixlore.dev>
References: <231517@nixpkgs.nixlore.dev> <231517.patch.d05b99995b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231517#discussion_r1192727539
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/synapse-bt/default.nix b/pkgs/applications/networking/p2p/synapse-bt/default.nix
> @@ -2,16 +2,16 @@
> [...]
> -    rev = version;
> -    sha256 = "01npv3zwia5d534zdwisd9xfng507adv4qkljf8z0zm0khqqn71a";
> +    rev = "2165fe22589d7255e497d196c1d42b4c2ace1408";
> +    hash = "sha256-2irXNgEK9BjRuNu3DUMElmf2vIpGzwoFneAEe97GRh4=";
>    };
>  
> -  cargoSha256 = "0sy0vlpkj967g9lyyh7ska8cpw5xh0g04kj071a32idrqc3dcjb1";
> +  cargoHash = "sha256-/s99NrQiVhmqGj5+A8VuifJV7bsR0t6gDls41gUaQdc=";

```
        specified: sha256-/s99NrQiVhmqGj5+A8VuifJV7bsR0t6gDls41gUaQdc=
            got:    sha256-TwXouPYM7Hg1HEr2KnEPScYFkC52PcQ5kb5aGP1gj9U=
```

I'm getting a hash mismatch here!
