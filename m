From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: playwright
Date: Thu, 09 Feb 2023 06:41:33 +0000
Message-ID: <215450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215450
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

***DISCLAIMER: I just installed NixOS for the first time (about a week ago) and I am IN LOVE!!! (and have a lot of passion right now) so excuse any over the top excitment***

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `playwright` on NixOS via the `configuration.nix`
2. run the required `playwright install` command after install
3. you will get a warning that `BEWARE: your OS is not officially supported by Playwright; downloading fallback build.`
4. if you try to run any `playwright` commands after that you get the error (see at the end):


### Additional context

[Here is the BUG on the playwright's github package](https://github.com/microsoft/playwright/issues/5501)](https://github.com/microsoft/playwright/issues/5501)

It sounds like they are willing to support NixOS if only someone from the Nix community will help them with the dependency management. 

# (This is what Nix does best people! Let's do this!)

### Notify maintainers

@techknowlogick 
@yrd 
@SuperSandro2000 

### Metadata


```
playwright open

╔══════════════════════════════════════════════════════╗
║ Host system is missing dependencies to run browsers. ║
║ Missing libraries:                                   ║
║     libgobject-2.0.so.0                              ║
║     libglib-2.0.so.0                                 ║
║     libnss3.so                                       ║
║     libnssutil3.so                                   ║
║     libsmime3.so                                     ║
║     libnspr4.so                                      ║
║     libatk-1.0.so.0                                  ║
║     libatk-bridge-2.0.so.0                           ║
║     libcups.so.2                                     ║
║     libgio-2.0.so.0                                  ║
║     libdrm.so.2                                      ║
║     libdbus-1.so.3                                   ║
║     libatspi.so.0                                    ║
║     libX11.so.6                                      ║
║     libXcomposite.so.1                               ║
║     libXdamage.so.1                                  ║
║     libXext.so.6                                     ║
║     libXfixes.so.3                                   ║
║     libXrandr.so.2                                   ║
║     libgbm.so.1                                      ║
║     libexpat.so.1                                    ║
║     libxcb.so.1                                      ║
║     libxkbcommon.so.0                                ║
║     libpango-1.0.so.0                                ║
║     libcairo.so.2                                    ║
║     libasound.so.2                                   ║
║     libwayland-client.so.0                           ║
╚══════════════════════════════════════════════════════╝

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215450
