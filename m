From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook fixes
Date: Wed, 19 Apr 2023 19:38:34 +0000
Message-ID: <227005.rc1171778707@nixpkgs.nixlore.dev>
In-Reply-To: <227005.patch.e797a476c62a@nixpkgs.nixlore.dev>
References: <227005@nixpkgs.nixlore.dev> <227005.patch.e797a476c62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227005#discussion_r1171778707
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix

do
```
  dontWrapGApps = true;

  preFixup = ''
    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
  '';
```

to not doublewrap
