From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Update/jetbrains
Date: Wed, 16 Sep 2020 20:21:29 +0000
Message-ID: <97359.c693644138@nixpkgs.nixlore.dev>
In-Reply-To: <97359@nixpkgs.nixlore.dev>
References: <97359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97359#issuecomment-693644138
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I didn't find a better place to ask but I tried running `update.pl` to update the jetbrains packages but I got following error:

```
$ cd pkgs/applications/editors/jetbrains
$ ./update.pl 
updating CLion RELEASE: 2020.2.1 -> 2020.2.2
Jetbrains published SHA256: b638369135a418855f07350b4d07658cd1e98dff2b80f6fa2fd11e5aaad3f3cd
Conversion into base32 yields: 1kgksfm5l7ni5zxgd01bzy6yklcccl3ls2rm0xgqa6546n8kcf5n
DataGrip RELEASE is up to date at 2020.2.2
GoLand RELEASE is up to date at 2020.2.2
updating IntelliJ IDEA RELEASE: 2020.2.1 -> 2020.2.2
Jetbrains published SHA256: e6c9e868da73a3e9936cd19d2bc99119a3cec8b622226a78583fc3ed0e4e764d
Conversion into base32 yields: 0kbn9q7fvhrzb1w6l8i2nv4cx8qrj74jp7fidj9yk8vkv9lfijg6
updating IntelliJ IDEA RELEASE: 2020.2.1 -> 2020.2.2
Jetbrains published SHA256: 269ba62b3ec9214864244ab490273cad6fb87f15ed6739c31129e7b758fe2685
Conversion into base32 yields: 1196zrcbgrr9271kjrzd2mzvhvxd7hkr1d2a4ij4h8f97qmsd6r6
updating MPS RELEASE: 2020.1.4 -> 2020.2
invalid sha256 in https://download.jetbrains.com/mps/2020.1/MPS-2020.2-202.6397.948.tar.gz.sha256 at ./update.pl line 75.
```

Does anyone know what I need to do to fix this? My knowledge in perl is like non existent, but I would be glad to help :)
