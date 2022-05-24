From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Tue, 24 May 2022 20:12:10 +0000
Message-ID: <169296.c1136386632@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1136386632
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/milahu/nixpkgs/blob/qt-6-init/pkgs/development/libraries/qt-6/modules/qtbase.nix#L249

```nix
      epoxy # for gdk-3.0
```

maybe belongs to `buildInputs`
problem is, qtbase takes forever to build, so i did not optimize these details
(but i guess there is a smarter way to check runtime deps than trial-and-error)
