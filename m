From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add bitbox02
Date: Sat, 30 May 2020 12:51:34 +0000
Message-ID: <89119.rc432839294@nixpkgs.nixlore.dev>
In-Reply-To: <89119.patch.d704e893c79d@nixpkgs.nixlore.dev>
References: <89119@nixpkgs.nixlore.dev> <89119.patch.d704e893c79d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89119#discussion_r432839294
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitbox02/default.nix b/pkgs/development/python-modules/bitbox02/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  propagatedBuildInputs = [ hidapi noiseprotocol protobuf ecdsa semver typing-extensions base58 ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Communicate with your BitBox02 using Python";
> +    homepage = https://github.com/digitalbitbox/bitbox02-firmware;
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.reardencode ];

```suggestion
    maintainers = with maintainers; [ reardencode ];
```
