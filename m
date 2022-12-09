From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kde-gear: 22.08.3 -> 22.12.0
Date: Fri, 09 Dec 2022 22:26:02 +0000
Message-ID: <205149.c1344847226@nixpkgs.nixlore.dev>
In-Reply-To: <205149@nixpkgs.nixlore.dev>
References: <205149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205149#issuecomment-1344847226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kmailtransport fails with 

```
kmailtransport> CMake Error in src/kmailtransport/plugins/smtp/CMakeLists.txt:
kmailtransport>   Imported target "KPim::SMTP" includes non-existent path
kmailtransport>
kmailtransport>     "/nix/store/ic9f73pdaq3ss6ivcwbd4rkfvvm6h030-ksmtp-22.12.0/include/KF5"
kmailtransport>
kmailtransport>   in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:
kmailtransport>
kmailtransport>   * The path was deleted, renamed, or moved to another location.
kmailtransport>
kmailtransport>   * An install or uninstall procedure did not complete successfully.
kmailtransport>
kmailtransport>   * The installation package was faulty and references files it does not
kmailtransport>   provide.
kmailtransport>
kmailtransport>
kmailtransport>
kmailtransport> CMake Error in src/kmailtransport/plugins/smtp/CMakeLists.txt:
kmailtransport>   Imported target "KPim::SMTP" includes non-existent path
kmailtransport>
kmailtransport>     "/nix/store/ic9f73pdaq3ss6ivcwbd4rkfvvm6h030-ksmtp-22.12.0/include/KF5"
kmailtransport>
kmailtransport>   in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:
kmailtransport>
kmailtransport>   * The path was deleted, renamed, or moved to another location.
kmailtransport>
kmailtransport>   * An install or uninstall procedure did not complete successfully.
kmailtransport>
kmailtransport>   * The installation package was faulty and references files it does not
kmailtransport>   provide.
```
