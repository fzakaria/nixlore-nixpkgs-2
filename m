From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd service: Default to INFO logLevel (upstream default)
Date: Sun, 11 Oct 2020 20:38:08 +0000
Message-ID: <100255.rc502963011@nixpkgs.nixlore.dev>
In-Reply-To: <100255.patch.a48fea4c5e53@nixpkgs.nixlore.dev>
References: <100255@nixpkgs.nixlore.dev> <100255.patch.a48fea4c5e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100255#discussion_r502963011
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -327,15 +327,12 @@ in
>  
>        logLevel = mkOption {
>          type = types.enum [ "QUIET" "FATAL" "ERROR" "INFO" "VERBOSE" "DEBUG" "DEBUG1" "DEBUG2" "DEBUG3" ];
> -        default = "VERBOSE";
> +        default = "INFO"; # upstream default
>          description = ''
>            Gives the verbosity level that is used when logging messages from sshd(8). The possible values are:
>            QUIET, FATAL, ERROR, INFO, VERBOSE, DEBUG, DEBUG1, DEBUG2, and DEBUG3. The default is VERBOSE. DEBUG and DEBUG1

```suggestion
          QUIET, FATAL, ERROR, INFO, VERBOSE, DEBUG, DEBUG1, DEBUG2, and DEBUG3. The default is INFO. DEBUG and DEBUG1
```
