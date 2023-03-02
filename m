From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom-surface: init at 2.4.0
Date: Thu, 02 Mar 2023 04:38:52 +0000
Message-ID: <217608.c1451289081@nixpkgs.nixlore.dev>
In-Reply-To: <217608@nixpkgs.nixlore.dev>
References: <217608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217608#issuecomment-1451289081
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should work:
```nix
(self: super: {
  libwacom = self.libwacom-surface.override { inherit (super) libwacom; };
})
```
