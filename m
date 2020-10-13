From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatext: 1.111.0 -> 1.115.0
Date: Tue, 13 Oct 2020 18:17:10 +0000
Message-ID: <99931.c707921447@nixpkgs.nixlore.dev>
In-Reply-To: <99931@nixpkgs.nixlore.dev>
References: <99931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99931#issuecomment-707921447
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't open `cudatext-gtk`.

There is no such binary, that's derivation name:

```nix
  cudatext-qt = callPackage ../applications/editors/cudatext { widgetset = "qt5"; };
  cudatext-gtk = callPackage ../applications/editors/cudatext { widgetset = "gtk2"; };
  cudatext = cudatext-qt;
```
