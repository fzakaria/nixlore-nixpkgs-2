From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackneyed: init at 0.8.2
Date: Fri, 01 Jul 2022 11:59:21 +0000
Message-ID: <179664.rc911898163@nixpkgs.nixlore.dev>
In-Reply-To: <179664.patch.b3eb3a35edbb@nixpkgs.nixlore.dev>
References: <179664@nixpkgs.nixlore.dev> <179664.patch.b3eb3a35edbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179664#discussion_r911898163
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/hackneyed/default.nix b/pkgs/data/icons/hackneyed/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "hackneyed";
> +  version = "0.8.2";
> +
> +  src = fetchFromGitLab {
> +    owner = "Enthymeme";
> +    repo = "hackneyed-x11-cursors";
> +    rev = "${version}";

```suggestion
    rev = version;
```
pname is already a string. See the [nixpkgs-manual](https://nixos.org/manual/nixpkgs/stable/#sec-syntax)
