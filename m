From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psw: init at 0.1.2
Date: Mon, 11 Jan 2021 03:08:28 +0000
Message-ID: <108986.rc554670051@nixpkgs.nixlore.dev>
In-Reply-To: <108986.patch.351b180f2a69@nixpkgs.nixlore.dev>
References: <108986@nixpkgs.nixlore.dev> <108986.patch.351b180f2a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108986#discussion_r554670051
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/psw/default.nix b/pkgs/tools/misc/psw/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "10raj4899i01f5v13w0wxdnjjicql2wjblkq1zcagrfv3ly3d0fy";
> +  };
> +
> +  cargoSha256 = "1w18rym0xnjk7vhrb2dc4cvhg659zbq5d2153gw2snxcbs7gh7r1";
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
