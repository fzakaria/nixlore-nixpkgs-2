From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run cache requires sudo to remove
Date: Wed, 14 Apr 2021 18:46:00 +0000
Message-ID: <119442.c819749972@nixpkgs.nixlore.dev>
In-Reply-To: <119442@nixpkgs.nixlore.dev>
References: <119442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119442#issuecomment-819749972
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. This is using an appimage that is converted from a nix package, so the files were originally in the nix store, then got put in an AppImage, then the AppImage got run using appimage-run. Is this the expected behaviour? I would expect putting something in an AppImage and back to wipe the permissions, but I'm not sure if that's a reasonable expectation.
