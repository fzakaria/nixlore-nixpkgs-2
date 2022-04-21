From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wp4nix: init at 1.0.0
Date: Thu, 21 Apr 2022 14:58:52 +0000
Message-ID: <169183.rc855283945@nixpkgs.nixlore.dev>
In-Reply-To: <169183.patch.3c0367bcc2e5@nixpkgs.nixlore.dev>
References: <169183@nixpkgs.nixlore.dev> <169183.patch.3c0367bcc2e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169183#discussion_r855283945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wp4nix/default.nix b/pkgs/development/tools/wp4nix/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "wp4nix";
> +    rev = "v${version}";
> +    sha256 = "sha256-WJteeFUMr684yZEtUP13MqRjJ1UAeo48AzOPdLEE65w=";
> +  };
> +
> +  vendorSha256 = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
