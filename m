From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hivelytracker: init at unstable-2020-02-10
Date: Mon, 18 Jan 2021 19:32:26 +0000
Message-ID: <95797.rc559763182@nixpkgs.nixlore.dev>
In-Reply-To: <95797.patch.983f28360067@nixpkgs.nixlore.dev>
References: <95797@nixpkgs.nixlore.dev> <95797.patch.983f28360067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95797#discussion_r559763182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hivelytracker/default.nix b/pkgs/applications/audio/hivelytracker/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    wrapProgram $out/bin/hivelytracker \
> +      --run "cd $out/share/hivelytracker"
> +
> +    # Also install the hvl2wav tool
> +    install -Dm755 hvl2wav/hvl2wav $out/bin/hvl2wav
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
