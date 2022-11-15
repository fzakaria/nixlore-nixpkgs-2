From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Various buildNpmPackage fixes
Date: Tue, 15 Nov 2022 08:21:49 +0000
Message-ID: <200470.c1314953664@nixpkgs.nixlore.dev>
In-Reply-To: <200470@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470#issuecomment-1314953664
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased my etherpad WIP on top of the latest changes here and `--fixup-lockfile` is failing to parse the `package-lock.json`:

```
Validating consistency between /build/source/src/package-lock.json and /nix/store/377pfxym8iy6dgv83a8bmmr9r668m39b-etherpad-lite-1.8.18-npm-deps/package-lock.json
Error: expected value at line 1 column 1
```

Haven't debugged this yet since I'm fighting with other stuff.
