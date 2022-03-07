From: "djgoku" <djgoku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ms liveshare macOS
Date: Mon, 07 Mar 2022 20:08:31 +0000
Message-ID: <163202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163202
X-GitHub-Login: djgoku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Support macOS/M1**
Currently live share is linux only. How would I start the process to add liveshare extension to support macOS and M1.

**Metadata**

The below does not work currently:
```
  vscodeExtensions = (with pkgs.vscode-extensions; [

  ]) ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
    {
      name = "vsliveshare";
      publisher = "ms-vsliveshare";
      version = "1.0.5418";
      sha256 = "11pnfvssn2vv975liwx5g7qm0l3l6q0lcl91hxgd0bwpkdzmnr1h";
    }
```

* homepage URL:
* source URL: https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/applications/editors/vscode/extensions/ms-vsliveshare-vsliveshare/default.nix
* license: mit, bsd, gpl2+ , ...
* platforms: unix, linux, darwin, m1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163202
