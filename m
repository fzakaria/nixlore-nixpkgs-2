From: "purefan" <purefan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ndi: 5.5.2 -> 5.6.0
Date: Fri, 04 Aug 2023 10:04:47 +0000
Message-ID: <247094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247094
X-GitHub-Login: purefan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
The version that we get to download from NDI is 5.6.0, I cannot find how to download older sdk versions from their website, so this change only updates the SHA and the version so we can install the only available version

## Things done

Im new to Nix and dont really know how to overwrite a file in a derivation to test it properly, I am assuming this is the only change needed but haven't tested anything really

I found the hash by 
- first downloading the SDK from their website (register + got email + clicked link in the email),
- `nix-hash type sha256 path/to/Install_NDI_SDK_v5_Linux.tar.gz`

and I found the specific version by uncompressing the tar file and running the sh file, accepting the license agreement, it created a bunch of files and in there was a version file with this `NDI 2023-07-26 r135585 v5.6.0`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/247094
base-commit: 4f5308922f99987cabb1821b675da86948af00b4
