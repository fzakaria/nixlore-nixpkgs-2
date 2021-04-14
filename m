From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk: 15.0.1-ga -> 16+36
Date: Wed, 14 Apr 2021 21:01:00 +0000
Message-ID: <116717.c819829026@nixpkgs.nixlore.dev>
In-Reply-To: <116717@nixpkgs.nixlore.dev>
References: <116717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116717#issuecomment-819829026
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I renamed the file to 16.nix to make further renames betwen `<version>.nix` and `default.nix` unnecessary.

I also added some options to make the version string more sensible:
```
[pbb@onyx:~/proj/nixpkgs]$ result/bin/java -version
openjdk version "16" 2021-03-16
OpenJDK Runtime Environment (build 16+36-nixos)
OpenJDK 64-Bit Server VM (build 16+36-nixos, mixed mode, sharing)

[pbb@onyx:~/proj/nixpkgs]$
```
I added another commit that updates the binary zulu jdk distribution for darwin, which is available under the same openjdk16 attribute. It would be very helpful if someone an a x86_64-darwin could test it.
