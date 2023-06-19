From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdatachannel: init at 0.18.5
Date: Mon, 19 Jun 2023 16:13:50 +0000
Message-ID: <237099.rc1234253434@nixpkgs.nixlore.dev>
In-Reply-To: <237099.patch.840afa1db7fc@nixpkgs.nixlore.dev>
References: <237099@nixpkgs.nixlore.dev> <237099.patch.840afa1db7fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237099#discussion_r1234253434
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdatachannel/default.nix b/pkgs/development/libraries/libdatachannel/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +, openssl
> +, srtp
> +, usrsctp
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libdatachannel";
> +  version = "0.18.4";

```suggestion
  version = "0.18.5";
```
New version has been released in the meantime
