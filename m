From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmpk: 0.5.1 -> 0.7.2
Date: Sat, 07 Nov 2020 20:17:40 +0000
Message-ID: <102521.c723490174@nixpkgs.nixlore.dev>
In-Reply-To: <102521@nixpkgs.nixlore.dev>
References: <102521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102521#issuecomment-723490174
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming I need some service or hardware to use this?

```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-102521]$ ./results/vmpk/bin/vmpk
Failure loading Qt5 translations for "en_US" from "/nix/store/dw26fwjr4lgwig2daikfagrpw4w2x8y5-qtbase-5.15.0/translations"
Failure loading VMPK translations for "en_US" from "/nix/store/g45ww56yrw0qjg2vrb764050hh6bdiyd-vmpk-0.7.2/bin/../share/vmpk/locale/"
Default MIDI IN driver "Network" not found
Default MIDI OUT driver "SonivoxEAS" not found
Unable to initialize all MIDI drivers. Terminating.
```
