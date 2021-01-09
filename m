From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxefmsynth: init at 1.3.5
Date: Sat, 09 Jan 2021 22:53:11 +0000
Message-ID: <108859.rc554482693@nixpkgs.nixlore.dev>
In-Reply-To: <108859.patch.b052255e34da@nixpkgs.nixlore.dev>
References: <108859@nixpkgs.nixlore.dev> <108859.patch.b052255e34da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108859#discussion_r554482693
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/oxefmsynth/default.nix b/pkgs/applications/audio/oxefmsynth/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/lib/lxvst
> +    cp oxevst64.so $out/lib/lxvst
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/oxesoft/oxefmsynth";
> +    description = "An open source VST 2.4 instrument plugin.";

```suggestion
    description = "An open source VST 2.4 instrument plugin";
```
