From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mousai: init at 0.3.1
Date: Sun, 04 Apr 2021 20:33:18 +0000
Message-ID: <118498.rc606850595@nixpkgs.nixlore.dev>
In-Reply-To: <118498.patch.1e4829a7859c@nixpkgs.nixlore.dev>
References: <118498@nixpkgs.nixlore.dev> <118498.patch.1e4829a7859c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118498#discussion_r606850595
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mousai/default.nix b/pkgs/applications/audio/mousai/default.nix
> @@ -0,0 +1,66 @@
> +{ fetchurl

```suggestion
{ lib
, fetchurl
```

Issue:

```bash
error: --- UndefinedVarError -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix-env
at: (58:15) in file: /home/nix-pkgs/.cache/nixpkgs-review/pr-118498/nixpkgs/pkgs/applications/audio/mousai/default.nix

    57| 
    58|   meta = with lib; {
      |               ^
    59|     description = "Simple application for identifying songs";

undefined variable 'lib'
```
