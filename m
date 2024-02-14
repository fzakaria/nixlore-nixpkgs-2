From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Wed, 14 Feb 2024 21:23:15 +0000
Message-ID: <251706.rc1490084484@nixpkgs.nixlore.dev>
In-Reply-To: <251706.rc1478382574@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev> <251706.rc1478382574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#discussion_r1490084484
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mozc/default.nix b/pkgs/development/libraries/mozc/default.nix
> @@ -0,0 +1,234 @@
> [...]
> +      runHook postInstall
> +    '';
> +  };
> +
> +  meta = with lib; {
> +    description = "The Open Source edition of Google Japanese Input bundled with the UT dictionary";
> +    homepage = "https://github.com/google/mozc";
> +    license = with licenses; [

There's a few I'm not completely sure of:

- Unicode licenses. They're apparently released under a BSD-like license, but the headers remain outdated: https://github.com/google/mozc/issues/7#issuecomment-95065007
- IPAdic licenses: https://github.com/google/mozc/blob/master/src/data/dictionary_oss/README.txt

Suggestions would be appreciated.
