From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saleae-logic-2: add desktop item
Date: Thu, 30 Sep 2021 00:15:54 +0000
Message-ID: <139447.c930639557@nixpkgs.nixlore.dev>
In-Reply-To: <139447@nixpkgs.nixlore.dev>
References: <139447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139447#issuecomment-930639557
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review!  I made your suggested change for the icon.

> Please use https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/copy-desktop-items.sh copyDesktopItems

I am a little stuck getting the `copyDesktopItems` function available in the `extraInstallCommands`, I keep getting this error:
```text
/build/.attr-0: line 5: copyDesktopItems: command not found
```

I could not find any references of `copyDesktopItems` being used with `appimageTools.wrapType2` in the repository.  Most things have it in `nativeBuildInputs`, but `appimageTools.wrapType2` does not have this attribute.  Could you help me out here?
