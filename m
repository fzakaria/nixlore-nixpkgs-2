From: "martantoine" <martantoine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tutanota: unexpected error
Date: Thu, 21 Sep 2023 09:56:03 +0000
Message-ID: <221379.c1729245204@nixpkgs.nixlore.dev>
In-Reply-To: <221379@nixpkgs.nixlore.dev>
References: <221379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221379#issuecomment-1729245204
X-GitHub-Login: martantoine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello

I am also experiencing this
When I launch tutanota desktop for the first time since restarting, I get an could not open the secret storage message, then once connected I get like you this error:
```
Feedback v3.112.6 - Error - UNKNOWN - linux



 Client: linux
 Type: UNKNOWN
 Tutanota version: 3.112.6
 Timestamp (UTC): Thu, 21 Sep 2023 09:47:34 GMT
 User agent:
Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) tutanota-desktop/3.112.6 Chrome/116.0.5845.188 Electron/26.2.1 Safari/537.36
Error
 Error message: Module did not self-register: '/nix/store/40v6y4mrn18d93f7j9yyfy15drp3314r-tutanota-desktop-3.112.6/share/tutanota-desktop/resources/app.asar.unpacked/desktop/better_sqlite3.node'.
Stacktrace: 
Error: Module did not self-register: '/nix/store/40v6y4mrn18d93f7j9yyfy15drp3314r-tutanota-desktop-3.112.6/share/tutanota-desktop/resources/app.asar.unpacked/desktop/better_sqlite3.node'.
    at process.func [as dlopen] (node:electron/js2c/asar_bundle:2:1869)
    at Object.<anonymous> (node:internal/modules/cjs/loader:1356:18)
    at Object.func [as .node] (node:electron/js2c/asar_bundle:2:2096)
    at Module.load (node:internal/modules/cjs/loader:1126:32)
    at node:internal/modules/cjs/loader:967:12
    at Function._load (node:electron/js2c/asar_bundle:2:13377)
    at Module.require (node:internal/modules/cjs/loader:1150:19)
    at require (node:internal/modules/cjs/helpers:110:18)
    at new iu (/nix/store/40v6y4mrn18d93f7j9yyfy15drp3314r-tutanota-desktop-3.112.6/share/tutanota-desktop/resources/app.asar/desktop/DesktopMain.js:13:125867)
    at lu.openDb (/nix/store/40v6y4mrn18d93f7j9yyfy15drp3314r-tutanota-desktop-3.112.6/share/tutanota-desktop/resources/app.asar/desktop/DesktopMain.js:13:137889)
```
My system:
```
ix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.53, NixOS, 23.05 (Stoat), 23.05.3580.5d017a8822e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
