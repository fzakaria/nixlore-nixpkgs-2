From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaxtomp3: use resholve not PATH
Date: Wed, 11 Jan 2023 03:19:46 +0000
Message-ID: <209620.r1243236891@nixpkgs.nixlore.dev>
In-Reply-To: <209620@nixpkgs.nixlore.dev>
References: <209620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209620#pullrequestreview-1243236891
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry to make you cycle again, but when I tried to use the interactive command it didn't work and I realized I gave you bad advice before.

With the edits in my inline comments, I'm able to get something that smells like it would work:

```console
$ result/bin/interactiveaaxtomp3
codec: mp3
compression level: 0
chapters: no
authcode: what?
loglevel: 1
aax-file: fakefile

/nix/store/m552rzlmqfs9x76h9jdg3z0nl2kgz4p1-aaxtomp3-1.3/bin/aaxtomp3 -e:mp3 --level 0 -s -A what? -l 1 fakefile

ERROR File NOT Found: fakefile
```
