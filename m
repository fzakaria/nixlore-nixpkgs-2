From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Option to enable decklink support in ffmpeg-full
Date: Wed, 01 Dec 2021 21:34:16 +0000
Message-ID: <148203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148203
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The support was outlined in https://github.com/NixOS/nixpkgs/commit/6ed1d9f525643ca7087a1e9a85f80664a058c0dc#diff-547e4d5699df1c405afdc0c2837df95959ed6de64f384ca5720ee37367eebcce but at that point the kernel module etc was missing. It will be added in https://github.com/NixOS/nixpkgs/pull/102512.

https://github.com/NixOS/nixpkgs/blob/a0dbe47318bbab7559ffbfa7c4872a517833409f/pkgs/development/libraries/ffmpeg-full/default.nix#L56

### Expected behavior
Use decklink devices like

`ffmpeg -f decklink -list_devices 1 -i dummy`

### Notify maintainers
@codyopel (not very active on github, maybe remove?) @risicle @SquarePear ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148203
