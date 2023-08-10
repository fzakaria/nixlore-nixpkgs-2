From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-assistant: init at 1.8
Date: Thu, 10 Aug 2023 18:08:26 +0000
Message-ID: <245930.rc1290504976@nixpkgs.nixlore.dev>
In-Reply-To: <245930.patch.7f6f891cb6d4@nixpkgs.nixlore.dev>
References: <245930@nixpkgs.nixlore.dev> <245930.patch.7f6f891cb6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245930#discussion_r1290504976
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btrfs-assistant/default.nix b/pkgs/tools/misc/btrfs-assistant/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "btrfs-assistant";
> +  version = "1.8";
> +
> +  src = fetchFromGitLab {
> +    owner = "btrfs-assistant";
> +    repo = "btrfs-assistant";
> +    rev = "${finalAttrs.version}";

```suggestion
    rev = finalAttrs.version
```
