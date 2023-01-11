From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wxmaxima out of date
Date: Wed, 11 Jan 2023 16:26:48 +0000
Message-ID: <210224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210224
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to update `wxmaxima` myself, but simply bumping the version number leads to the fallowing error:

```
-- Looking for wxWidgets in:           /nix/store/fnz241dg38svrdgqjxfxv8d68izbf719-wxwidgets-3.2.1
-- Looking for wxWidgets libraries in: 
CMake Error at /nix/store/blqlkgmvs12h8m8rhbv7pmyj7jyxxp37-cmake-3.24.3/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find wxWidgets (missing: wxWidgets_LIBRARIES) (Required is at
  least version "3")
Call Stack (most recent call first):
  /nix/store/blqlkgmvs12h8m8rhbv7pmyj7jyxxp37-cmake-3.24.3/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/blqlkgmvs12h8m8rhbv7pmyj7jyxxp37-cmake-3.24.3/share/cmake-3.24/Modules/FindwxWidgets.cmake:977 (find_package_handle_standard_args)
  CMakeLists.txt:137 (find_package)


-- Configuring incomplete, errors occurred!
```

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: [wxmaxima](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/math/wxmaxima/default.nix)
current version: [22.05](https://github.com/wxMaxima-developers/wxmaxima/releases/tag/Version-22.05.0) 
desired version: [22.12](https://github.com/wxMaxima-developers/wxmaxima/releases/tag/Version-22.12.0)

###### Notify maintainers
maintainers: @doronbehar 

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210224
