From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tedicross: 0.8.7 -> 0.11.2
Date: Thu, 11 Aug 2022 07:27:31 +0000
Message-ID: <186057.c1211639952@nixpkgs.nixlore.dev>
In-Reply-To: <186057@nixpkgs.nixlore.dev>
References: <186057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186057#issuecomment-1211639952
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tedicross crashes like this:
```
Aug 11 07:24:29 tedicross tedicross[335]: internal/modules/cjs/loader.js:905
Aug 11 07:24:29 tedicross tedicross[335]:   throw err;
Aug 11 07:24:29 tedicross tedicross[335]:   ^
Aug 11 07:24:29 tedicross tedicross[335]: Error: Cannot find module '/nix/store/6yz8hlzvgxcii3mjsfrpnh61fyq9wz39-tedicross-0.11.2/lib/node_modules/tedicross/main.js'
Aug 11 07:24:29 tedicross tedicross[335]:     at Function.Module._resolveFilename (internal/modules/cjs/loader.js:902:15)
Aug 11 07:24:29 tedicross tedicross[335]:     at Function.Module._load (internal/modules/cjs/loader.js:746:27)
Aug 11 07:24:29 tedicross tedicross[335]:     at Function.executeUserEntryPoint [as runMain] (internal/modules/run_main.js:75:12)
Aug 11 07:24:29 tedicross tedicross[335]:     at internal/main/run_main_module.js:17:47 {
Aug 11 07:24:29 tedicross tedicross[335]:   code: 'MODULE_NOT_FOUND',
Aug 11 07:24:29 tedicross tedicross[335]:   requireStack: []
Aug 11 07:24:29 tedicross tedicross[335]: }
```
