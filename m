From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asterisk: 13.38.0 -> 13.38.2, 16.15.0 -> 16.17.0, 17.9.0 -> 17.9.3, 18.1.0 -> 18.3.0
Date: Tue, 20 Apr 2021 23:00:32 +0000
Message-ID: <119789.c823655870@nixpkgs.nixlore.dev>
In-Reply-To: <119789@nixpkgs.nixlore.dev>
References: <119789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119789#issuecomment-823655870
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mh weird, can't reproduce the build failure anymore. I even ran it 5 times in a row and it failed reliably?

Anyway, lets merge this, as the following builds for me:

```
nix build .#asterisk .#asterisk_13 .#asterisk_16 .#asterisk_17 .#asterisk_18 .#asterisk-lts .#asterisk-stable .#asterisk-module-sccp
```
