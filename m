From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqitch: opt-in powerful templates
Date: Tue, 07 Feb 2023 07:58:45 +0000
Message-ID: <211809.r1286558099@nixpkgs.nixlore.dev>
In-Reply-To: <211809@nixpkgs.nixlore.dev>
References: <211809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211809#pullrequestreview-1286558099
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, thanks for making the fixes. It's now looking a lot better.

A few minor nitpicks:
- `rec` is not needed for `perlPackages.AppSqitch`
- The commit messages needs some tweaks so they reference the attribute they are changing
  - `perlPackages.sqitch: 1.1.0 -> 1.3.1` should be `perlPackages.AppSqitch: 1.1.0 -> 1.3.1`
  - `feat(perlPackages.sqitch): add Template-Toolkit support` should be `sqitch: add templateToolkitSupport` (or something similar), and no need to wrap it in `feat()`

Apart from that it looks good.

Result of `nixpkgs-review pr 211809` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  44 packages built:

- freecell-solver
- hydra_unstable
- libsForQt5.kpat (plasma5Packages.kpat)
- perl534Packages.AppSqitch
- perl534Packages.Autodia
- perl534Packages.CatalystControllerHTMLFormFu
- perl534Packages.CatalystDevel
- perl534Packages.CatalystViewTT
- perl534Packages.Connector
- perl534Packages.StringTT
- perl534Packages.TaskCatalystTutorial
- perl534Packages.TaskFreecellSolverTesting
- perl534Packages.TemplateGD
- perl534Packages.TemplatePluginAutoformat
- perl534Packages.TemplatePluginClass
- perl534Packages.TemplatePluginIOAll
- perl534Packages.TemplatePluginJSONEscape
- perl534Packages.TemplatePluginJavaScript
- perl534Packages.TemplateTimer
- perl534Packages.TemplateToolkit
- perl536Packages.AppSqitch
- perl536Packages.Autodia
- perl536Packages.CatalystControllerHTMLFormFu
- perl536Packages.CatalystDevel
- perl536Packages.CatalystViewTT
- perl536Packages.Connector
- perl536Packages.StringTT
- perl536Packages.TaskCatalystTutorial
- perl536Packages.TaskFreecellSolverTesting
- perl536Packages.TemplateGD
- perl536Packages.TemplatePluginAutoformat
- perl536Packages.TemplatePluginClass
- perl536Packages.TemplatePluginIOAll
- perl536Packages.TemplatePluginJSONEscape
- perl536Packages.TemplatePluginJavaScript
- perl536Packages.TemplateTimer
- perl536Packages.TemplateToolkit
- pysolfc
- rehex
- slimserver
- sqitchMysql
- sqitchPg
- sympa
- tsung
