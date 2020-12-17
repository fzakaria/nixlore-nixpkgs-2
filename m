From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsa: init at unstable-2020-12-16
Date: Thu, 17 Dec 2020 10:26:09 +0000
Message-ID: <91203.rc544977244@nixpkgs.nixlore.dev>
In-Reply-To: <91203.patch.0d0ff21f2f25@nixpkgs.nixlore.dev>
References: <91203@nixpkgs.nixlore.dev> <91203.patch.0d0ff21f2f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91203#discussion_r544977244
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zsa-udev-rules/default.nix b/pkgs/os-specific/linux/zsa-udev-rules/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "unstable-2020-06-20";
> +
> +  # TODO: use version and source from nixpkgs/pkgs/development/tools/wally-cli/default.nix after next release
> +  src = fetchFromGitHub {
> +    owner = "zsa";
> +    repo = "wally";
> +    rev = "39ada98c490156afc8dd14f7efe2bf9cbf200361";
> +    sha256 = "1nxral952sfdsjrfj8p22873zs89lwswlip4i9xv4a32r368h627";

```suggestion
    rev = "e5dde3c700beab39fb941c6941e55535bf9b2af6";
    sha256 = "0pkybi32r1hrmpa1mc8qlzhv7xy5n5rr5ah25lbr0cipp1bda417";
```
