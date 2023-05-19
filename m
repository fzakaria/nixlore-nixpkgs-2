From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mqttui: 0.18.0 -> 0.19.0
Date: Fri, 19 May 2023 01:47:36 +0000
Message-ID: <232593.rc1198467983@nixpkgs.nixlore.dev>
In-Reply-To: <232593.patch.0b0df14f76c0@nixpkgs.nixlore.dev>
References: <232593@nixpkgs.nixlore.dev> <232593.patch.0b0df14f76c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232593#discussion_r1198467983
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mqttui/default.nix b/pkgs/tools/networking/mqttui/default.nix
> @@ -7,22 +7,23 @@
> [...]
> +  version = "0.19.0";
>  
>    src = fetchFromGitHub {
>      owner = "EdJoPaTo";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-XREY86CcxH+YqzOpu5vXiP6lIZaj+twKQgGmn7MR1As=";
> +    rev = "refs/tags/${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
