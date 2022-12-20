From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snekim: init at 1.2.0
Date: Tue, 20 Dec 2022 10:11:03 +0000
Message-ID: <199681.c1359121903@nixpkgs.nixlore.dev>
In-Reply-To: <199681@nixpkgs.nixlore.dev>
References: <199681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199681#issuecomment-1359121903
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The snekim executable gives this error tho:
> 
> ```
> > ./result/bin/snekim
> INFO: Initializing raylib 4.2
> INFO: Supported raylib modules:
> INFO:     > rcore:..... loaded (mandatory)
> INFO:     > rlgl:...... loaded (mandatory)
> INFO:     > rshapes:... loaded (optional)
> INFO:     > rtextures:. loaded (optional)
> INFO:     > rtext:..... loaded (optional)
> INFO:     > rmodels:... loaded (optional)
> INFO:     > raudio:.... loaded (optional)
> WARNING: GLFW: Error: 65542 Description: GLX: Failed to load GLX
> WARNING: GLFW: Failed to initialize Window
> FATAL: Failed to initialize Graphic Device
> ```
> 
> when not run with `steam-run`

This was fixed by using raylib from nixpkgs (dynamic lib instead of static).
