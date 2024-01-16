From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: 64Gram
Date: Tue, 16 Jan 2024 01:57:01 +0000
Message-ID: <257056.c1892959639@nixpkgs.nixlore.dev>
In-Reply-To: <257056@nixpkgs.nixlore.dev>
References: <257056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257056#issuecomment-1892959639
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ telegram-desktop, fetchFromGitHub, lib, ... }:
telegram-desktop.overrideAttrs (old: rec {

  pname = "64Gram";
  version = "1.1.9";

  src = fetchFromGitHub {
    owner = "TDesktop-x64";
    repo = "tdesktop";
    rev = "v${version}";

    fetchSubmodules = true;
    hash = "sha256-26pjijU8rS4hIrlmFrY3NuB420Q+LvHVERr7pn5kHlc=";
  };
})
```
