From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tts: 0.13.2 -> 0.13.3
Date: Sat, 22 Apr 2023 19:52:13 +0000
Message-ID: <227656.rc1174456074@nixpkgs.nixlore.dev>
In-Reply-To: <227656.patch.7c7baa0b781b@nixpkgs.nixlore.dev>
References: <227656@nixpkgs.nixlore.dev> <227656.patch.7c7baa0b781b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227656#discussion_r1174456074
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bnnumerizer/default.nix b/pkgs/development/python-modules/bnnumerizer/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  pythonImportsCheck = [ "bnnumerizer" ];
> +
> +  meta = with lib; {
> +    description = "Bangla Number text to String Converter";
> +    homepage = "https://pypi.org/project/bnnumerizer/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mic92 ];

```suggestion
    maintainers = teams.tts.members;
```
