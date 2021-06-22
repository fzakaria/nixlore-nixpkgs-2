From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmark: 0.29.0 -> 0.30.0; dynamically link; cleanup
Date: Tue, 22 Jun 2021 21:28:42 +0000
Message-ID: <127672.c866346927@nixpkgs.nixlore.dev>
In-Reply-To: <127672@nixpkgs.nixlore.dev>
References: <127672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127672#issuecomment-866346927
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also in `neochat` on nixos x86_64:

```
CMake Error in src/CMakeLists.txt:
  Imported target "cmark::cmark" includes non-existent path

    "/nix/store/zy9in9rd3w61rpsrxah5ywy13vw8jbrz-cmark-0.30.0/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```
