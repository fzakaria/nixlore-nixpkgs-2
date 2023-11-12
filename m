From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Sun, 12 Nov 2023 21:29:33 +0000
Message-ID: <259855.rc1390486058@nixpkgs.nixlore.dev>
In-Reply-To: <259855.patch.5b38e9fe1310@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev> <259855.patch.5b38e9fe1310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#discussion_r1390486058
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xpipe/default.nix b/pkgs/applications/networking/xpipe/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +  arch = {
> +    x86_64-linux = "x86_64";
> +    aarch64-linux = "arm64";
> +  }.${system} or throwSystem;
> +
> +  hash = {
> +    x86_64-linux = "sha256-DM2ZCwbGlezoIH5kXisoqeku0832XIqV4WCA5Qxkviw=";

```suggestion
    x86_64-linux = "sha256-/cumOKaWPdAruMLZP2GMUdocIhsbo59dc4Q3ngc/JOc=";
```
Fails to build otherwise.
