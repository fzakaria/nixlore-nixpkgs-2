From: "haze" <haze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Sat, 19 Jun 2021 13:20:48 +0000
Message-ID: <95903.c864405629@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-864405629
X-GitHub-Login: haze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~/temp/nix $ cat /etc/nix/nix.conf                  
build-users-group = nixbld
system = aarch64-darwin
 85.19ms ~/temp/nix $ nix-build -A defaultPackage.aarch64-darwin
these derivations will be built:
  /nix/store/lx0k17qsdckm1y2m944nwq7y73xl7ks2-nix-2.4pre19700101_e6150de.drv
error: a 'aarch64-darwin' with features {} is required to build '/nix/store/lx0k17qsdckm1y2m944nwq7y73xl7ks2-nix-2.4pre19700101_e6150de.drv', but I am a 'x86_64-darwin' with features {benchmark, big-parallel, nixos-test}                                                                                   
```
