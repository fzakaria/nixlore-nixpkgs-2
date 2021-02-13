From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscx/ms-vsliveshare-vsliveshare: 1.0.2902 -> 1.0.3629
Date: Sat, 13 Feb 2021 21:55:17 +0000
Message-ID: <112909.c778683498@nixpkgs.nixlore.dev>
In-Reply-To: <112909@nixpkgs.nixlore.dev>
References: <112909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112909#issuecomment-778683498
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it why it stopped working for me. Even with this I can't make it work (it used to).
> 
> ```
> [29243:0212/192431.609953:INFO:CONSOLE(25)] "%cTRACE color: #888 Error: ENOENT: no such file or directory, open '/nix/store/15gdwjpd10qnah9ibf22vald3k8x0sng-vscode-1.53.2/lib/vscode/resources/app/extensions/node_modules/package.json'", source: file:///nix/store/15gdwjpd10qnah9ibf22vald3k8x0sng-vscode-1.53.2/lib/vscode/resources/app/out/vs/code/electron-browser/sharedProcess/sharedProcessMain.js (25)
> ```
> 
> How do you configure it ?

You're right. Sharing or joining does not seem to work anymore.

I see this error when running with `code --verbose`:

```
[17308:0215/154610.626840:INFO:CONSOLE(1734)] "Activating extension 'ms-vsliveshare.vsliveshare' failed: EROFS: read-only file system, open '/nix/store/lhp2xig3p4jpjv07kx6chpl9b5pm1hb2-vscode-extension-ms-vsliveshare-vsliveshare-1.0.3629/share/vscode/extensions/ms-vsliveshare.vsliveshare/dotnet_modules/vsls-agent.lock'.", source: file:///nix/store/15gdwjpd10qnah9ibf22vald3k8x0sng-vscode-1.53.2/lib/vscode/resources/app/out/vs/workbench/workbench.desktop.main.js (1734)
```
