From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: init at 15.1.1
Date: Sat, 15 Oct 2022 01:33:28 +0000
Message-ID: <194942.rc996234567@nixpkgs.nixlore.dev>
In-Reply-To: <194942.patch.0c8d67f641b1@nixpkgs.nixlore.dev>
References: <194942@nixpkgs.nixlore.dev> <194942.patch.0c8d67f641b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194942#discussion_r996234567
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  sha256 = {
> +    x86_64-linux = "0pijb8p0rm681pmxsmrn0ybixyphwkaswabvji06s2y8kr55vxq9";
> +    x86_64-darwin = "1y1s4hsdhki14jsfibhh56z47104id465k3a7fsx74n0ijygijb4";
> +    x86_64-windows = "02x93zg5093mx4in80pgh3pbkrmwj9rmj7i85flfl0450zlxwaws";
> +  }.${system} or throwSystem;
> +in
> +  stdenv.mkDerivation rec {


Indent the code properly:

```suggestion
in
stdenv.mkDerivation rec {
```
