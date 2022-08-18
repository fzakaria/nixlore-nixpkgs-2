From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doggo: init at 0.5.4
Date: Thu, 18 Aug 2022 05:07:43 +0000
Message-ID: <186894.rc948653571@nixpkgs.nixlore.dev>
In-Reply-To: <186894.patch.397ad93dd379@nixpkgs.nixlore.dev>
References: <186894@nixpkgs.nixlore.dev> <186894.patch.397ad93dd379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186894#discussion_r948653571
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/doggo/default.nix b/pkgs/tools/networking/doggo/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  with lib;
> +    buildGoModule rec {
> +      pname = "doggo";
> +      version = "0.5.4";
> +      vendorSha256 = "sha256-pyzu89HDFrMQqYJZC2vdqzOc6PiAbqhaTgYakmN0qj8=";
> +      src = fetchFromGitHub {
> +        owner = "mr-karan";
> +        repo = "doggo";

```suggestion
        repo = pname;
```
