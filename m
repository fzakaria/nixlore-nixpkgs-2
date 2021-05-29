From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diopser: init at unstable-2021-5-13
Date: Sat, 29 May 2021 01:30:22 +0000
Message-ID: <123931.rc641871214@nixpkgs.nixlore.dev>
In-Reply-To: <123931.patch.8ae4e61907f4@nixpkgs.nixlore.dev>
References: <123931@nixpkgs.nixlore.dev> <123931.patch.8ae4e61907f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123931#discussion_r641871214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/diopser/default.nix b/pkgs/applications/audio/diopser/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      repo = "function2";
> +      rev = version;
> +      hash = "sha256-JceZU8ZvtYhFheh8BjMvjjZty4hcYxHEK+IIo5X4eSk=";
> +    };
> +  };
> +
> +  juce = rec {
> +    version = "1a5fb5992a1a4e28e998708ed8dce2cc864a30d7";

```suggestion
  juce = {
    version = "unstable-XXXX-XX-XX";
```

replace XXXX-XX-XX with the date of the commit.
