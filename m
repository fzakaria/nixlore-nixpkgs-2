From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opera-dev: init at 101.0.4822.0
Date: Fri, 30 Jun 2023 23:16:31 +0000
Message-ID: <232524.c1615268268@nixpkgs.nixlore.dev>
In-Reply-To: <232524@nixpkgs.nixlore.dev>
References: <232524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232524#issuecomment-1615268268
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is **broken** currently - Opera 101+ requires both qt5 and qt6:

```
> error: auto-patchelf could not satisfy dependency libQt6Gui.so.6 wanted by /nix/store/mnn0hrk8cfw8nqfv9wy36qyyxbvf9jin-opera-developer-101.0.4843.0/usr/lib/x86_64-linux-gnu/opera-developer/libqt6_shim.so
> error: auto-patchelf could not satisfy dependency libQt6Core.so.6 wanted by /nix/store/mnn0hrk8cfw8nqfv9wy36qyyxbvf9jin-opera-developer-101.0.4843.0/usr/lib/x86_64-linux-gnu/opera-developer/libqt6_shim.so
> error: auto-patchelf could not satisfy dependency libQt5Widgets.so.5 wanted by /nix/store/mnn0hrk8cfw8nqfv9wy36qyyxbvf9jin-opera-developer-101.0.4843.0/usr/lib/x86_64-linux-gnu/opera-developer/libqt5_shim.so
> error: auto-patchelf could not satisfy dependency libQt5Gui.so.5 wanted by /nix/store/mnn0hrk8cfw8nqfv9wy36qyyxbvf9jin-opera-developer-101.0.4843.0/usr/lib/x86_64-linux-gnu/opera-developer/libqt5_shim.so
> error: auto-patchelf could not satisfy dependency libQt5Core.so.5 wanted by /nix/store/mnn0hrk8cfw8nqfv9wy36qyyxbvf9jin-opera-developer-101.0.4843.0/usr/lib/x86_64-linux-gnu/opera-developer/libqt5_shim.so
```

I'm not proficient enough with building packages depending on qt to solve this one myself...
