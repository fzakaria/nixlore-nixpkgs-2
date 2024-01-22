From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 22.2.2 -> 23.1.4
Date: Mon, 22 Jan 2024 17:50:47 +0000
Message-ID: <249293.c1904511845@nixpkgs.nixlore.dev>
In-Reply-To: <249293@nixpkgs.nixlore.dev>
References: <249293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249293#issuecomment-1904511845
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! Tried building this on my local M1 Apple machine and got an error:

```
λ nix-build -A dbeaver
...
[ERROR] Failed to execute goal org.eclipse.tycho:tycho-compiler-plugin:3.0.1:compile (default-compile) on project org.jkiss.dbeaver.data.office: Compilation failure: Compilation failure: 
[ERROR] /private/tmp/nix-build-dbeaver-23.1.4-maven-deps.drv-0/source/plugins/org.jkiss.dbeaver.data.office/src/org/jkiss/dbeaver/data/office/export/DataExporterXLSX.java:[546] 
[ERROR]         final XSSFCellStyle style = (XSSFCellStyle) this.style.clone();
[ERROR]                                                                ^^^^^
[ERROR] The method clone() from the type Object is not visible
[ERROR] 1 problem (1 error)
```
