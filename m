From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add bitbox02
Date: Sat, 30 May 2020 12:51:45 +0000
Message-ID: <89119.rc432839301@nixpkgs.nixlore.dev>
In-Reply-To: <89119.patch.35701abfc044@nixpkgs.nixlore.dev>
References: <89119@nixpkgs.nixlore.dev> <89119.patch.35701abfc044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89119#discussion_r432839301
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/noiseprotocol/default.nix b/pkgs/development/python-modules/noiseprotocol/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [ scapy ];
> +  propagatedBuildInputs = [ cryptography ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Python Implementation of Noise Protocol Framework";
> +    homepage = https://github.com/plizonczyk/noiseprotocol;
> +    license = licenses.mit;
> +    maintainers = [ maintainers.reardencode ];

```suggestion
    maintainers = with maintainers; [ reardencode ];
```
