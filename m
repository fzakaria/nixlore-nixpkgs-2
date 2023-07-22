From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various packages: pin boost179
Date: Sat, 22 Jul 2023 14:42:26 +0000
Message-ID: <244831.c1646598731@nixpkgs.nixlore.dev>
In-Reply-To: <244831@nixpkgs.nixlore.dev>
References: <244831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244831#issuecomment-1646598731
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`opendungeons` is still failing to build for me
```
/build/source/source/modes/MenuModeEditorNew.cpp: In member function 'bool MenuModeEditorNew::launchSelectedButtonPressed(const CEGUI::EventArgs&)':
/build/source/source/modes/MenuModeEditorNew.cpp:138:37: error: 'std::string boost::filesystem::extension(const path&)' is deprecated: Use path::extension() instead [-Werror=deprecated-declarations]
  138 |     if (boost::filesystem::extension(level) != ".level") {
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
In file included from include/boost/filesystem.hpp:21,
                 from /build/source/source/modes/MenuModeEditorNew.cpp:36:
include/boost/filesystem/convenience.hpp:29:20: note: declared here
```
