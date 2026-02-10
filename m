From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename packages to lower case?
Date: Tue, 10 Feb 2026 15:21:43 +0000
Message-ID: <188001.c3878465496@nixpkgs.nixlore.dev>
In-Reply-To: <188001@nixpkgs.nixlore.dev>
References: <188001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188001#issuecomment-3878465496
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what about hooks:

list of keys in `pkgs` ending in `Hook`
- `__flattenIncludeHackHook`
- `addBinToPathHook`
- `autoPatchcilHook`
- `autoPatchelfHook`
- `autoReconfHook`
- `autoreconfHook`
- `breakpointHook`
- `bsdSetupHook`
- `ctestCheckHook`
- `darwinMinVersionHook`
- `dieHook`
- `dubBuildHook`
- `dubCheckHook`
- `dubSetupHook`
- `ensureNewerSourcesForZipFilesHook`
- `ensureNewerSourcesHook`
- `gitSetupHook`
- `gogUnpackHook`
- `hareHook`
- `libcosmicAppHook`
- `makeSetupHook`
- `memcachedTestHook`
- `mesonEmulatorHook`
- `mpiCheckPhaseHook`
- `patchPpdFilesHook`
- `pnpmConfigHook`
- `postgresqlTestHook`
- `redisTestHook`
- `sphinxHook`
- `stripJavaArchivesHook`
- `udevCheckHook`
- `updateAutotoolsGnuConfigScriptsHook`
- `versionCheckHook`
- `wafHook`
- `wrapGAppsHook`
- `wrapGAppsNoGuiHook`
- `wrapGNUstepAppsHook`
- `wrapWithXFileSearchPathHook`
- `writableTmpDirAsHomeHook`
- `xcbuildHook`
- `yarnBuildHook`
- `yarnConfigHook`
- `yarnInstallHook`

they are not really packages but also kinda packages
