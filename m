From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: init at 2.9.1
Date: Sun, 30 Jan 2022 19:11:14 +0000
Message-ID: <149751.rc795235815@nixpkgs.nixlore.dev>
In-Reply-To: <149751.patch.d59d843f217c@nixpkgs.nixlore.dev>
References: <149751@nixpkgs.nixlore.dev> <149751.patch.d59d843f217c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149751#discussion_r795235815
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpulsar/default.nix b/pkgs/development/libraries/libpulsar/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "libpulsar";
> +  version = "2.9.1";
> +
> +  src = fetchurl {
> +    sha512 = "sha512-NKHiL7D/Lmnn6ICpQyUmmQYQETz4nZPJU9/4LMRDUQ3Pck6qDh+t6CRk+b9UQ2Vb0jvPIGTjEsSp2nC7TJk3ug==";
> +    url = "https://archive.apache.org/dist/pulsar/pulsar-${version}/apache-pulsar-${version}-src.tar.gz";

Some other Apache packages use `mirror://apache/` - might want to do the same here?
