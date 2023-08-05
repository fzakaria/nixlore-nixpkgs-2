From: "mahmoudajawad" <mahmoudajawad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault running Android emulator provided by androidenv.composeAndroidPackages
Date: Sat, 05 Aug 2023 17:38:16 +0000
Message-ID: <219745.c1666561966@nixpkgs.nixlore.dev>
In-Reply-To: <219745@nixpkgs.nixlore.dev>
References: <219745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219745#issuecomment-1666561966
X-GitHub-Login: mahmoudajawad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 helped me with this issue in Matrix channel today when suggested defining `LD_LIBRARY_PATH` in shell:
```
          LD_LIBRARY_PATH="${pkgs.libglvnd}/lib";
```
