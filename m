From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenpaste: init at 1.3
Date: Sat, 03 Jun 2023 19:07:28 +0000
Message-ID: <235623.rc1215733168@nixpkgs.nixlore.dev>
In-Reply-To: <235623.patch.84147995a72c@nixpkgs.nixlore.dev>
References: <235623@nixpkgs.nixlore.dev> <235623.patch.84147995a72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235623#discussion_r1215733168
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/lenpaste/default.nix b/pkgs/servers/lenpaste/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  subPackages = [ "cmd" ];
> +
> +  postInstall = ''
> +    mv $out/bin/cmd $out/bin/lenpaste
> +  '';
> +
> +  meta = with lib; {
> +    description = "Open source analogue of pastebin.com. There is its own API.";

```suggestion
    description = "A web service that allows you to share notes anonymously, an alternative to pastebin.com";
```

See https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
and "`meta.description` should" in https://github.com/NixOS/nixpkgs/blob/8d0598da60f5e81748da095cc5eefc31d6e59ec3/CONTRIBUTING.md#submitting-changes
