From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlantis: 0.19.4 -> 0.19.6
Date: Sat, 09 Jul 2022 06:12:31 +0000
Message-ID: <180797.r1033484861@nixpkgs.nixlore.dev>
In-Reply-To: <180797@nixpkgs.nixlore.dev>
References: <180797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180797#pullrequestreview-1033484861
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Minor update from upstream, mostly dependencies updates and bug fixes.

Binary still good:

```
 % /nix/store/xm0b8ps929ngnnp13n8np1r5g6jl4s05-atlantis-0.19.6/bin/
atlantis -h 
Terraform Pull Request Automation

Usage:
  atlantis [command]

Available Commands:
  help        Help about any command
  server      Start the atlantis server
  testdrive   Start a guided tour of Atlantis
  version     Print the current Atlantis version

Flags:
  -h, --help   help for atlantis

Use "atlantis [command] --help" for more information about a command.
```

Reviewed-by: jpotier <jpotier@users.noreply.github.com>
