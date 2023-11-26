From: "cimm" <cimm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: KWordQuiz
Date: Sun, 26 Nov 2023 20:29:40 +0000
Message-ID: <253021.c1826888504@nixpkgs.nixlore.dev>
In-Reply-To: <253021@nixpkgs.nixlore.dev>
References: <253021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253021#issuecomment-1826888504
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to package this application as an exercise and got stuck on:

```
CMake Error at CMakeLists.txt:87 (find_package):
  By not providing "FindLibKEduVocDocument.cmake" in CMAKE_MODULE_PATH this
  project has asked CMake to find a package configuration file provided by
  "LibKEduVocDocument", but CMake did not find one.
```

Seems to be needing the `LibKEduVocDocument` library, which, as far as I can tell, is not yet packaged in `nixpkgs`.

I am not a Nix packager or Qt expert by any stretch. Someone else might have better luck.
