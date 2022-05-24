From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/s3backer: init
Date: Tue, 24 May 2022 17:50:08 +0000
Message-ID: <169835.rc880796092@nixpkgs.nixlore.dev>
In-Reply-To: <169835.patch.b934e52be903@nixpkgs.nixlore.dev>
References: <169835@nixpkgs.nixlore.dev> <169835.patch.b934e52be903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169835#discussion_r880796092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/s3backer.nix b/nixos/modules/services/network-filesystems/s3backer.nix
> @@ -0,0 +1,97 @@
> [...]
> +  mountOption = {name, ...}: {options = {
> +    accessFile = mkOption {
> +      default = null;
> +      type = types.nullOr types.path;
> +      description = ''
> +       Specify a file containing `accessID:accessKey' pairs, one per-line.  Blank lines and lines beginning with a `#' are ignored.  If no
> +               --accessKey or --accessKeyEnv is specified, this file will be searched for the entry matching the access ID specified via --accessId; if no
> +               --accessId is specified, the first entry in this file will be used.  If not specified, $HOME/.s3backer_passwd will be used.

```suggestion
       Specify a file containing `accessID:accessKey' pairs, one per-line.  Blank lines and lines beginning with a `#' are ignored.
       If no --accessKey or --accessKeyEnv is specified, this file will be searched for the entry matching the access ID specified via --accessId;
       if no --accessId is specified, the first entry in this file will be used. If not specified, $HOME/.s3backer_passwd will be used.
```
There is one space after a period. Also please wrap at logical places, not 2 words into a sentence.
