From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quiet: init at 2.3.2
Date: Wed, 18 Dec 2024 16:03:37 +0000
Message-ID: <254839.c2551714028@nixpkgs.nixlore.dev>
In-Reply-To: <254839@nixpkgs.nixlore.dev>
References: <254839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254839#issuecomment-2551714028
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An error is logged at startup, but it doesn't seem to matter much.
```
2024-12-18T16:02:17.453Z ERROR desktop:main:invitation Can't update .desktop file Error: EACCES: permission denied, open '/home/username/.local/share/applications/quiet.desktop'
    at Object.openSync (node:fs:600:3)
    at Object.func [as openSync] (node:electron/js2c/asar_bundle:2:1822)
    at Object.writeFileSync (node:fs:2221:35)
    at updateExecPath (/nix/store/m9yr3wc19zaq4agzs94hgpkd0zhws0k3-quiet-2.3.2-extracted/resources/app.asar/dist/main/invitation.js:57:22)
    at updateDesktopFile (/nix/store/m9yr3wc19zaq4agzs94hgpkd0zhws0k3-quiet-2.3.2-extracted/resources/app.asar/dist/main/invitation.js:35:36)
    at Object.<anonymous> (/nix/store/m9yr3wc19zaq4agzs94hgpkd0zhws0k3-quiet-2.3.2-extracted/resources/app.asar/dist/main/main.js:57:44)
    at Module._compile (node:internal/modules/cjs/loader:1174:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1229:10)
    at Module.load (node:internal/modules/cjs/loader:1044:32)
    at Module._load (node:internal/modules/cjs/loader:885:12)
```
