From: "9p4" <9p4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mission-center
Date: Thu, 20 Jul 2023 19:02:18 +0000
Message-ID: <243327.c1644447203@nixpkgs.nixlore.dev>
In-Reply-To: <243327@nixpkgs.nixlore.dev>
References: <243327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243327#issuecomment-1644447203
X-GitHub-Login: 9p4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around that by downloading libnvtop and bundling it as part of the application (since patches needed to happen anyway).

From the package I built already (https://git.sr.ht/~fd/nix-configs/tree/main/item/custompkgs/mission-center/default.nix):

```
  nvtop = fetchFromGitHub {
    owner = "Syllo";
    repo = "nvtop";
    rev = "9a8458b541a195a0c5cadafb66e240962c852b39";
    hash = "sha256-iFBZbESRTuwgLSUuHnjcXwmpvdeQrd3oUJd7BRyxu84=";
  };
```
