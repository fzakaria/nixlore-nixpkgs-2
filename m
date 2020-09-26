From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terranix: init at 2.3.0
Date: Sat, 26 Sep 2020 23:50:06 +0000
Message-ID: <98880.rc495507259@nixpkgs.nixlore.dev>
In-Reply-To: <98880.patch.e3a920bfa9a6@nixpkgs.nixlore.dev>
References: <98880@nixpkgs.nixlore.dev> <98880.patch.e3a920bfa9a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98880#discussion_r495507259
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terranix/default.nix b/pkgs/applications/networking/cluster/terranix/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  pname = "terranix";
> +  version = "2.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mrVanDalo";
> +    repo = "terranix";
> +    rev = "2.3.0";

Maybe reuse `version`?

```suggestion
    rev = version;
```

(Check whether this makes a `rec` necessary, I cannot remember that.)
