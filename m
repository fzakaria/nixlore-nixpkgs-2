From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Proton games don't start anymore
Date: Mon, 09 Aug 2021 15:51:45 +0000
Message-ID: <130699.c895337034@nixpkgs.nixlore.dev>
In-Reply-To: <130699@nixpkgs.nixlore.dev>
References: <130699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130699#issuecomment-895337034
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be fixed in SteamLinuxRuntime_soldier depot 0.20210723.18, currently available in the `client_beta` branch.

soldier depot 0.20210723.18 (Steampipe build ID 7074429) has now been promoted to the default branch.

If you are experiencing similar symptoms with an up-to-date "Steam Linux Runtime - soldier", please open a separate issue with [full details](https://github.com/ValveSoftware/steam-runtime/blob/master/doc/reporting-steamlinuxruntime-bugs.md#essential-information), minimally including `SteamLinuxRuntime_soldier/VERSIONS.txt` and the error messages from the log. Sorry, "it's broken" is not enough information to diagnose a bug or find a solution.

I am not a NixOS user or developer, so I don't know how NixOS developers prefer to manage their issue reports, but I suspect they would also find it easier for regression reports to be a separate issue with full details.
