From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnifalcon: init at 1.1
Date: Fri, 14 Aug 2020 09:09:17 +0000
Message-ID: <95355.rc470505950@nixpkgs.nixlore.dev>
In-Reply-To: <95355.patch.885b4d95edbf@nixpkgs.nixlore.dev>
References: <95355@nixpkgs.nixlore.dev> <95355.patch.885b4d95edbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95355#discussion_r470505950
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnifalcon/default.nix b/pkgs/development/libraries/libnifalcon/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://qdot.github.com/libnifalcon/";
> +    description = "Open source drivers for the Novint Falcon haptic controller";
> +    license = licenses.bsd3;
> +
> +    longDescription =
> +      ''libnifalcon is a development library for the NovInt Falcon,

Please move the `''` up behind longDescription, so it looks like this:
```
longDescription = ''
  libnifalcon is a development library for the NovInt Falcon,
  [...]
'';
```
