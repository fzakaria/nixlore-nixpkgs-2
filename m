From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: 0.8.25 -> 0.8.26
Date: Thu, 05 Nov 2020 02:09:31 +0000
Message-ID: <102812.rc517740266@nixpkgs.nixlore.dev>
In-Reply-To: <102812.patch.932efc3528cb@nixpkgs.nixlore.dev>
References: <102812@nixpkgs.nixlore.dev> <102812.patch.932efc3528cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102812#discussion_r517740266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
> @@ -7,18 +7,16 @@
> [...]
> +  version = "0.8.26";
>  
>    src = fetchFromGitHub {
>      owner = "paritytech";
>      repo = "polkadot";
>      rev = "v${version}";
> -    sha256 = "1jdklmysr25rlwgx7pz0jw66j1w60h98kqghzjhr90zhynzh39lz";
> +    sha256 = "1bvma6k3gsjqh8w76k4kf52sjg8wxn1b7a409kmnmmvmd9j6z5ia";

```suggestion
    sha256 = "0pacmmvvjgzmaxgg47qbfhqwl02jxj3i6vnmkjbj9npzqfmqf72d";
```

I got a mismatch.
