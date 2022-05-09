From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] roxctl: init at 3.69.1
Date: Mon, 09 May 2022 14:01:27 +0000
Message-ID: <168512.rc868049671@nixpkgs.nixlore.dev>
In-Reply-To: <168512.patch.313ba53df597@nixpkgs.nixlore.dev>
References: <168512@nixpkgs.nixlore.dev> <168512.patch.313ba53df597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168512#discussion_r868049671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/roxctl/default.nix b/pkgs/applications/networking/cluster/roxctl/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +buildGoModule rec {
> +  pname = "roxctl";
> +  version = "3.69.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "stackrox";
> +    repo = "stackrox";
> +    rev = "${version}";

```suggestion
    rev = version;
```
