From: "almino" <almino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Tue, 28 Nov 2023 22:26:21 +0000
Message-ID: <237978.c1830857856@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1830857856
X-GitHub-Login: almino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SebTM I have the same issue, this is most likely related to [microsoft/vscode#184124](https://github.com/microsoft/vscode/issues/184124). The temporary fix to keep using Wayland is by setting `"window.titleBarStyle": "custom"` in the user settings. If you're using the home-manager module for vscode, it's `programs.vscode.userSettings."window.titleBarStyle" = "custom";`.

I had to remove `programs.vscode.userSettings."window.titleBarStyle" = "custom";` to make VSCodium work again.

VSCodium "About" dialog
```
Version: 1.83.1
Release: 23285
Commit: 36d13de33ac0d6c684f10f99cff352e2f58228b3
Date: 2023-10-12T18:26:29.496Z
Electron: 25.8.4
ElectronBuildId: undefined
Chromium: 114.0.5735.289
Node.js: 18.15.0
V8: 11.4.183.29-electron.0
OS: Linux x64 6.1.63
```
