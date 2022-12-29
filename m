From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2022.Q4.4 -> 2023.Q1.1
Date: Thu, 29 Dec 2022 16:52:22 +0000
Message-ID: <200532.c1367460442@nixpkgs.nixlore.dev>
In-Reply-To: <200532@nixpkgs.nixlore.dev>
References: <200532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200532#issuecomment-1367460442
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Flakebi I tested on my app by adding a flake input from this branch and exporting `VK_ICD_FILENAMES=${pkgs.amdvlk}/share/vulkan/icd.d`.

```
• Added input 'nixpkgs-amdvlk':
    'github:r-ryantm/nixpkgs/60dcdc6648043150e1650bd5c9c01cfc3967ba33' (2022-12-16)
```

It built from source and worked fine. Needed zlib at runtime as you noted though.
