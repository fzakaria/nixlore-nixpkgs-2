From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenJDK 14 build fails with "output 'openjfx-modular-sdk-14-ga' is not allowed to refer to the following paths: openjdk-headless-11.0.8+10"
Date: Tue, 11 Aug 2020 00:44:11 +0000
Message-ID: <95117.c671659844@nixpkgs.nixlore.dev>
In-Reply-To: <95117@nixpkgs.nixlore.dev>
References: <95117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95117#issuecomment-671659844
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
56cff958e8cb371aa1e81d1aa1462632d634d23b is the first bad commit
commit 56cff958e8cb371aa1e81d1aa1462632d634d23b
Author: Benjamin Asbach <asbachb@users.noreply.github.com>
Date:   Sun Aug 2 08:57:10 2020 +0200

    openjdk: 11.0.7 -> 11.0.8
    
    Also added `minor` variable to reflect naming scheme introduced in java 9: https://bugs.openjdk.java.net/browse/JDK-8061493

 pkgs/development/compilers/openjdk/11.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)
```
