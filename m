From: "exzombie" <exzombie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to start Flutter renderer: No available configurations for the given pixel format
Date: Tue, 27 Feb 2024 08:39:12 +0000
Message-ID: <248097.c1966040485@nixpkgs.nixlore.dev>
In-Reply-To: <248097@nixpkgs.nixlore.dev>
References: <248097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248097#issuecomment-1966040485
X-GitHub-Login: exzombie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this issue with the `localsend` program on a non-NixOS system where it is installed with `home-manager`. No issues on NixOS, with the same version of nixpkgs. I also tried running it with `nixgl`. Could it be flutter/flutter/issues/134771? Although the version of flutter in nixpkgs-23.11 is 3.13.8, which IIUC should include the fix 🤔
