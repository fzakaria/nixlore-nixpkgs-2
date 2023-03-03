From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] r-modules: Replace MRAN with Posit
Date: Fri, 03 Mar 2023 00:51:58 +0000
Message-ID: <219275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219275
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR switches to the [Posit mirror](https://packagemanager.rstudio.com/client/#/repos/2/overview) for CRAN, since [MRAN is retiring](https://techcommunity.microsoft.com/t5/azure-sql-blog/microsoft-r-application-network-retirement/ba-p/3707161). I have not configured for [private mirrors](https://discourse.nixos.org/t/mran-microsoft-r-application-network-being-shutdown-will-this-affect-how-r-packages-get-into-nixpkgs/24671), yet. Resolves #209871.

@alexvorobiev @jbedo @Kupac

###### Things done

- Generated cran-packages.nix and built dplyr on aarch64-darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/219275
base-commit: 236bc362bac6d46ef62a3249f4dd1e5acb8cd1b9
