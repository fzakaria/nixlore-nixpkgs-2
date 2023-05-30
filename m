From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tremotesf: init at 2.4.0
Date: Tue, 30 May 2023 18:09:21 +0000
Message-ID: <232488.c1568860322@nixpkgs.nixlore.dev>
In-Reply-To: <232488@nixpkgs.nixlore.dev>
References: <232488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232488#issuecomment-1568860322
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can add to your nix configuration and check:
```nix
packages = with pkgs; [
  (pkgs.callPackage ./tremotesf.nix { })
];
```
sorry for not responding.
