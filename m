From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: init at 31.0.0p1
Date: Tue, 01 Jun 2021 06:17:31 +0000
Message-ID: <124992.c851851235@nixpkgs.nixlore.dev>
In-Reply-To: <124992@nixpkgs.nixlore.dev>
References: <124992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124992#issuecomment-851851235
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
failed to initialize build cache at /homeless-shelter/.cache/go-build: mkdir /homeless-shelter: permission denied
make[2]: *** [vendor/boringssl/crypto/CMakeFiles/crypto.dir/build.make:104: vendor/boringssl/crypto/err_data.c] Error 1
make[2]: *** Deleting file 'vendor/boringssl/crypto/err_data.c'
make[1]: *** [CMakeFiles/Makefile2:1351: vendor/boringssl/crypto/CMakeFiles/crypto.dir/all] Error 2
make: *** [Makefile:171: all] Error 2
builder for '/nix/store/7zfz1im7k03y87hb051mg7b67hr5irrn-android-tools-31.0.0p1.drv' failed with exit code 2
error: build of '/nix/store/7zfz1im7k03y87hb051mg7b67hr5irrn-android-tools-31.0.0p1.drv' failed
```
Oops.
