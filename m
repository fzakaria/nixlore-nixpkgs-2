From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace PolyMC with successor
Date: Wed, 19 Oct 2022 15:59:14 +0000
Message-ID: <196480.c1284240791@nixpkgs.nixlore.dev>
In-Reply-To: <196480@nixpkgs.nixlore.dev>
References: <196480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196480#issuecomment-1284240791
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current status of these various projects isn't immediately obvious, so I thought I'd summarize it. I definitely don't think only looking at the current status is enough to make a decision (historical context is very important), but it's important to know.

* [Launcher](https://github.com/MultiMC/Launcher) is an open-source Minecraft launcher. It uses intentionally generic branding and does not have its own API keys, so a builder will realistically need to provide them.
* [MultiMC](https://multimc.org/) is a closed-source Minecraft launcher built based on the Launcher codebase, with a similar relationship to Visual Studio Code and `Code - OSS`. On Linux, the only supported way of using it is via unmodified official binaries with a working auto-updater, and the developers are strongly against packages which don't follow this. There is an open Nixpkgs PR adding a package complying with this.
* [PolyMC](https://polymc.org/) is an open-source Minecraft launcher forked from Launcher due to disagreements in the direction of the project, with a similar relationship to Vim and Neovim. The current developers have expressed that they do not think they are capable of maintaining the project.
* [Prism Launcher](https://prismlauncher.org/) is an open-source Minecraft launcher forked from PolyMC. It continues the direction of past PolyMC development, and has several active developers.
