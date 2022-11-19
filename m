From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go2tv: init at 1.13.0
Date: Sat, 19 Nov 2022 06:02:17 +0000
Message-ID: <199231.c1320812205@nixpkgs.nixlore.dev>
In-Reply-To: <199231@nixpkgs.nixlore.dev>
References: <199231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199231#issuecomment-1320812205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin now fails with 

```
# fyne.io/fyne/v2/internal/driver/glfw
menu_darwin.m:10:1: error: unknown type name 'NSControlStateValue'; did you mean 'NSCellStateValue'?
/nix/store/yydafvwas3hia0rl0f30mmhv2kh5lazx-apple-framework-AppKit/Library/Frameworks/AppKit.framework/Headers/NSCell.h:73:19: note: 'NSCellStateValue' declared here
menu_darwin.m:10:32: error: use of undeclared identifier 'NSControlStateValueOn'
menu_darwin.m:11:1: error: unknown type name 'NSControlStateValue'; did you mean 'NSCellStateValue'?
/nix/store/yydafvwas3hia0rl0f30mmhv2kh5lazx-apple-framework-AppKit/Library/Frameworks/AppKit.framework/Headers/NSCell.h:73:19: note: 'NSCellStateValue' declared here
menu_darwin.m:11:33: error: use of undeclared identifier 'NSControlStateValueOff'
```
