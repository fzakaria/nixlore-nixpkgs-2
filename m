From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaxtomp3: use resholve not PATH
Date: Wed, 11 Jan 2023 04:36:17 +0000
Message-ID: <209620.r1243276043@nixpkgs.nixlore.dev>
In-Reply-To: <209620@nixpkgs.nixlore.dev>
References: <209620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209620#pullrequestreview-1243276043
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
$ interactiveaaxtomp3
codec: mp3
compression level: 1
chapters: yes
authcode: what
loglevel: 3
aax-file: nofile

/nix/store/m552rzlmqfs9x76h9jdg3z0nl2kgz4p1-aaxtomp3-1.3/bin/aaxtomp3 -e:mp3 --level 1 -c -A what -l 3 nofile

2023-01-10 22:34:37-0600 DEBUG Command line options as set
=Start==========================================================================
codec          = libmp3lame
extension      = mp3
mode           = chaptered
container      = mp3
targetdir      = 
completedir    = 
auth_code      = what
keepArtist     = -1
authorOverride = 
audibleCli     = 0
=End============================================================================
2023-01-10 22:34:37-0600 DEBUG Variables set based on file extention
=Start==========================================================================
aaxc                  = 0
originalAudibleCliVar = 0
audibleCli            = 0
=End============================================================================
2023-01-10 22:34:37-0600 ERROR File NOT Found: nofile
```

:)

Reviewed-by: abathur <abathur@users.noreply.github.com>
