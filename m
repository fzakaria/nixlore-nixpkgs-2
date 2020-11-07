From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: init at 2.07
Date: Sat, 07 Nov 2020 07:13:11 +0000
Message-ID: <102939.rc519146593@nixpkgs.nixlore.dev>
In-Reply-To: <102939.patch.aec3bd0bcb79@nixpkgs.nixlore.dev>
References: <102939@nixpkgs.nixlore.dev> <102939.patch.aec3bd0bcb79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102939#discussion_r519146593
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seaweedfs/default.nix b/pkgs/applications/networking/seaweedfs/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +buildGoModule rec {
> +  pname = "seaweedfs";
> +  version = "2.07";
> +
> +  src = fetchFromGitHub {
> +    owner = "chrislusf";
> +    repo = "seaweedfs";
> +    rev = "${version}";

```suggestion
    rev = version;
```
