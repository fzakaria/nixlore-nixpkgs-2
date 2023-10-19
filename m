From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses.eclipse-dsl: Init at 2023-09
Date: Thu, 19 Oct 2023 16:42:30 +0000
Message-ID: <236094.r1688212583@nixpkgs.nixlore.dev>
In-Reply-To: <236094@nixpkgs.nixlore.dev>
References: <236094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236094#pullrequestreview-1688212583
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hmm. I can confirm that it builds & tries to launch on x86_64 & aarch64, but it fails on both. On one it just errors out, on the other it messes with my night mode before crashing the entire desktop session. But, `eclipses.eclipse-java` from the same tree fails in the same manner on both systems… Some incompatibility with system vs master? Maybe @jerith666 could check if this works for them.

- Please squash the commits and just init it as version 2023-09, the first commit wouldn't work on its own due to how the version-related attributes are handled in the `eclipses` attrset.

- Please retitle commit & PR to the correct attribute for the package: `eclipses.eclipse-dsl`.

- At the top of the file is a comment to help with testing & updating all of the `eclipses.eclipse-` variants, please add `dsl` there:
https://github.com/NixOS/nixpkgs/blob/21fbcce7a85b4280bd22ecd5a3d260774b8dc010/pkgs/applications/editors/eclipse/default.nix#L9-L12
