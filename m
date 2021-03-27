From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protonmail-bridge: 1.5.0 -> 1.6.9
Date: Sat, 27 Mar 2021 17:52:31 +0000
Message-ID: <117814.c808769401@nixpkgs.nixlore.dev>
In-Reply-To: <117814@nixpkgs.nixlore.dev>
References: <117814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117814#issuecomment-808769401
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * warning: [unclear-gpl](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md)
>       `gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.
>       Near pkgs/applications/networking/protonmail-bridge/default.nix:33:5:
>       ```
>          |
>       33 |     license = licenses.gpl3;
>          |     ^
>       ```

Seems like they use **gpl3Plus**. @thyol mind fixing that in a separate commit (same PR just another commit).

Excerpt from https://github.com/ProtonMail/proton-bridge/blob/master/COPYING_NOTES.md

> ProtonMail Bridge is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation, either version 3 of the License, or (at your option) any later version.
