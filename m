From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] python310Packages.afdko: 3.9.0 -> 3.9.1
Date: Tue, 26 Jul 2022 09:03:12 +0000
Message-ID: <182941.c1195208761@nixpkgs.nixlore.dev>
In-Reply-To: <182941@nixpkgs.nixlore.dev>
References: <182941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182941#issuecomment-1195208761
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Trying to update your python package, unfortunately the libxml2 not found error reoccurs 

```
  -- Found LibXml2: /nix/store/c8p91c6fm67f4ldza6d811wfj61far9f-libxml2-2.9.14/lib/libxml2.so (found version "2.9.14")
  -- Could not locate LibXml2 or system is Linux, will install externally & statically link
  CMake Error at /nix/store/grd724gvgblkvklrmbdyqm5jp8phyb7r-cmake-3.23.2/share/cmake-3.23/Modules/ExternalProject.cmake:2540 (message):
    error: could not find git for clone of external.libxml2
  Call Stack (most recent call first):
    /nix/store/grd724gvgblkvklrmbdyqm5jp8phyb7r-cmake-3.23.2/share/cmake-3.23/Modules/ExternalProject.cmake:3640 (_ep_add_download_command)
    cmake/ExternalLibXML2.cmake:23 (ExternalProject_Add)
    CMakeLists.txt:50 (include)


  -- Configuring incomplete, errors occurred!
```
