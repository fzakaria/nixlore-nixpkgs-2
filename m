From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Fri, 17 Mar 2023 22:19:11 +0000
Message-ID: <221075.rc1140764127@nixpkgs.nixlore.dev>
In-Reply-To: <221075.patch.692c28ec10f0@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev> <221075.patch.692c28ec10f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#discussion_r1140764127
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +        To use ReGreet, {option}`services.greetd` has to be enabled and
> +        {option}`services.greetd.settings.default_session` should contain the
> +        appropriate configuration to launch
> +        {option}`config.programs.regreet.package`. For examples, see the
> +        [ReGreet Readme](https://github.com/rharish101/ReGreet#set-as-default-session).
> +
> +        A minimal configuration that launches ReGreet in `cage` is enabled by

```suggestion
        A minimal configuration that launches ReGreet in {command}`cage` is enabled by
```

This is super nitpicky, but other than this, the PR looks good to me now!
