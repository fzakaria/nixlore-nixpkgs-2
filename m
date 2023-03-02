From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom-surface: init at 2.4.0
Date: Thu, 02 Mar 2023 03:57:49 +0000
Message-ID: <217608.c1451261708@nixpkgs.nixlore.dev>
In-Reply-To: <217608@nixpkgs.nixlore.dev>
References: <217608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217608#issuecomment-1451261708
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have tested this beforehand but I'm getting infinite recursion when setting
```nix
nixpkgs.overlay = [
  (self: super: {
    libwacom = super.libwacom-surface;
  })
];
```
Any idea how to fix that?
