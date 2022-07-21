From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rain: init at 1.2.0
Date: Thu, 21 Jul 2022 21:40:44 +0000
Message-ID: <182351.rc927124481@nixpkgs.nixlore.dev>
In-Reply-To: <182351.patch.214c291f5564@nixpkgs.nixlore.dev>
References: <182351@nixpkgs.nixlore.dev> <182351.patch.214c291f5564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182351#discussion_r927124481
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rain/default.nix b/pkgs/development/tools/rain/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-6YKZy6sdy1Yi2cDaLMA54GBTZ9uPhYi5Cq5QqCGbD5k=";
> +  };
> +
> +  vendorSha256 = "sha256-e3R8+xarofbx3Ky6JIfDbysTQETCUaQj/QmzAiU7fZk=";
> +
> +  subPackages = [ "./cmd/rain" ];

```suggestion
  subPackages = [ "cmd/rain" ];
```
