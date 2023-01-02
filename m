From: "dibusure" <dibusure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord (ordinary) with openasar doesn't work
Date: Mon, 02 Jan 2023 12:42:16 +0000
Message-ID: <208749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208749
X-GitHub-Login: dibusure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When i open the discord (at cli too) it crashes with error:
```[OpenAsar > BuildInfo] { releaseChannel: 'stable', version: '0.0.22' }
[OpenAsar > Modules] Checking
Error: Cannot find module '/home/dibusure/.config/discord/0.0.22/modules/discord_desktop_core'
Require stack:
- /nix/store/30i97k1vnv44j23qrw8xix0bh9xyrirs-discord-0.0.22/opt/Discord/resources/app.asar/utils/requireNative.js
- /nix/store/30i97k1vnv44j23qrw8xix0bh9xyrirs-discord-0.0.22/opt/Discord/resources/app.asar/bootstrap.js
- /nix/store/30i97k1vnv44j23qrw8xix0bh9xyrirs-discord-0.0.22/opt/Discord/resources/app.asar/index.js
- 
    at Module._resolveFilename (internal/modules/cjs/loader.js:887:15)
    at Function.n._resolveFilename (electron/js2c/browser_init.js:261:1128)
    at Module._load (internal/modules/cjs/loader.js:732:27)
    at Function.f._load (electron/js2c/asar_bundle.js:5:12913)
    at Module.require (internal/modules/cjs/loader.js:959:19)
    at require (internal/modules/cjs/helpers.js:88:18)
    at module.exports (/nix/store/30i97k1vnv44j23qrw8xix0bh9xyrirs-discord-0.0.22/opt/Discord/resources/app.asar/utils/requireNative.js:1:74)
    at startCore (/nix/store/30i97k1vnv44j23qrw8xix0bh9xyrirs-discord-0.0.22/opt/Discord/resources/app.asar/bootstrap.js:1:1448)
    at EventEmitter.<anonymous> (/nix/store/30i97k1vnv44j23qrw8xix0bh9xyrirs-discord-0.0.22/opt/Discord/resources/app.asar/bootstrap.js:1:2467)
    at Object.onceWrapper (events.js:421:28) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/30i97k1vnv44j23qrw8xix0bh9xyrirs-discord-0.0.22/opt/Discord/resources/app.asar/utils/requireNative.js',
    '/nix/store/30i97k1vnv44j23qrw8xix0bh9xyrirs-discord-0.0.22/opt/Discord/resources/app.asar/bootstrap.js',
    '/nix/store/30i97k1vnv44j23qrw8xix0bh9xyrirs-discord-0.0.22/opt/Discord/resources/app.asar/index.js',
    undefined
  ]
} uncaughtException
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install discord with openasar according to [wiki](https://nixos.wiki/wiki/Discord#OpenAsar)
2. Run `discord` in terminal

### Expected behavior
Discord is launching normally with openasar and opening openasar settings

### Screenshots
Output in "Describe the bug"

### Additional context
0-0

### Notify maintainers
@MP2E @devins2518 @artturin @infinidoge

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 22.11 (Raccoon), 22.11.20221230.6a0d270`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208749
