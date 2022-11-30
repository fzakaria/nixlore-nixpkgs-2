From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace requires a tgz archive that is unavailable to download
Date: Wed, 30 Nov 2022 20:47:18 +0000
Message-ID: <199320.c1332717710@nixpkgs.nixlore.dev>
In-Reply-To: <199320@nixpkgs.nixlore.dev>
References: <199320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199320#issuecomment-1332717710
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Came here to report the same. [The page for 22.7](https://www.citrix.com/downloads/workspace-app/legacy-workspace-app-for-linux/workspace-app-for-linux-latest-OLD1.html) has only 22.7.0.14 available for download.

I can't tell how to use [`supportedVersions`](https://github.com/NixOS/nixpkgs/blob/350fd0044447ae8712392c6b212a18bdf2433e71/pkgs/applications/networking/remote/citrix-workspace/sources.nix) to use a different version (tried `pkgs.citrix_workspace.override.version = "22.05.0";` to no avail), maybe @azahi or @Ma27 can help with that?
