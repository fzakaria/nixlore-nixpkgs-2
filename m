From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystalline: init at 0.7.0
Date: Sun, 06 Mar 2022 15:34:52 +0000
Message-ID: <163021.c1059984500@nixpkgs.nixlore.dev>
In-Reply-To: <163021@nixpkgs.nixlore.dev>
References: <163021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163021#issuecomment-1059984500
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
baked_file_system: checking...
Resolving dependencies
Locked version 0.10.0 for baked_file_system was not found in git: https://github.com/schovi/baked_file_system.git.

Please run `shards update`
error: builder for '/nix/store/aqm33vv2r25kjs6nrp754lfyxikkq5d1-crystalline-0.5.0.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking source archive /nix/store/dkr4i79bk9lfpvi3gg95dvdc1ii317iv-source
       > source root is source
       > patching sources
       > configuring
       > building
       > baked_file_system: checking...
       > Resolving dependencies
       > Locked version 0.10.0 for baked_file_system was not found in git: https://github.com/schovi/baked_file_system.git.
       >
       > Please run `shards update`
       For full logs, run 'nix log /nix/store/aqm33vv2r25kjs6nrp754lfyxikkq5d1-crystalline-0.5.0.drv'.
```
I get this error when building even though I already updated the shards file.

Version 0.10.0 exists too in https://github.com/schovi/baked_file_system.git.
