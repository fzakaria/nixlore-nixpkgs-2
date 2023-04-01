From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.18.4 -> 0.19.1
Date: Sat, 01 Apr 2023 09:00:51 +0000
Message-ID: <224152.c1492884098@nixpkgs.nixlore.dev>
In-Reply-To: <224152@nixpkgs.nixlore.dev>
References: <224152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224152#issuecomment-1492884098
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/e3652e0735fbec227f342712f180f4f21f0594f2/pkgs/servers/sunshine/default.nix#L124-L129
I thing that you can remove both of these, there doesn't seem to be a difference when compiling.
```
-- Checking for module 'appindicator3-0.1'
--   No package 'appindicator3-0.1' found
CMake Warning at CMakeLists.txt:437 (message):
  Couldn't find appindicator, disabling tray icon
```
Also libappindicator seems to be required.
