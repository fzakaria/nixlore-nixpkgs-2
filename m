From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] purism-ectool: init at 0.3.5
Date: Fri, 20 Aug 2021 21:22:56 +0000
Message-ID: <134999.rc693225750@nixpkgs.nixlore.dev>
In-Reply-To: <134999.patch.ea4302c83008@nixpkgs.nixlore.dev>
References: <134999@nixpkgs.nixlore.dev> <134999.patch.ea4302c83008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134999#discussion_r693225750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/purism/ectool.nix b/pkgs/os-specific/linux/purism/ectool.nix
> @@ -0,0 +1,28 @@
> [...]
> +in
> +rustPlatform.buildRustPackage rec {
> +  pname = "purism-ectool";
> +  version = "0.3.5";
> +
> +  src = gitsrc + /tool;
> +
> +  cargoSha256 = "sha256:16ahi0qpwfk7vc2wymishg19rbyadv4sk1hp0qzsjj0m3s9ws3yh";

```suggestion
  cargoSha256 = "16ahi0qpwfk7vc2wymishg19rbyadv4sk1hp0qzsjj0m3s9ws3yh";
```
