From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pygame: fix build by pinning SDL2 to 2.24.2
Date: Tue, 28 Feb 2023 17:35:38 +0000
Message-ID: <218824.c1448591052@nixpkgs.nixlore.dev>
In-Reply-To: <218824@nixpkgs.nixlore.dev>
References: <218824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218824#issuecomment-1448591052
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 218824` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python310Packages.rl-coach

  6 packages failed to build:

- python311Packages.pygame => #218680
- python311Packages.pygame-gui => depends on pygame
- python311Packages.pygetwindow => depends on pygame
- python311Packages.pyrect => depends on pygame
- python311Packages.pytmx => depends on pygame
- python311Packages.pyautogui => depends on pygame

  13 packages built:

- SDL2_2_24
- _20kly
- brutalmaze
- endgame-singularity
- frescobaldi
- pysolfc
- python310Packages.pyautogui
- python310Packages.pygame
- python310Packages.pygame-gui
- python310Packages.pygetwindow
- python310Packages.pyrect
- python310Packages.pytmx
- video2midi
