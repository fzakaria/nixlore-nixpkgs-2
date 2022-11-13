From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: fix plugin location using RPATH
Date: Sun, 13 Nov 2022 09:59:29 +0000
Message-ID: <200830.c1312690648@nixpkgs.nixlore.dev>
In-Reply-To: <200830@nixpkgs.nixlore.dev>
References: <200830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200830#issuecomment-1312690648
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:
```
LD_LIBRARY_PATH="/nix/store/1awy5ywcl0bs38hjxaqqxsa2qjmh0z23-xrootd-5.5.1/lib${LD_LIBRARY_PATH:+:}${LD_LIBRARY_PATH-}" xrdcp root://eospublic.cern.ch//eos/opendata/cms/Run2011A/ElectronHad/AOD/12Oct2013-v1/20001/001F9231-F141-E311-8F76-003048F00942.root /dev/shm
```
does work.

That's probably why ROOT has `setxrd.sh` and `setxrd.csh` in its `$out/bin`.
