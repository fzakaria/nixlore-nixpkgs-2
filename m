From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Mon, 12 Jan 2026 20:50:36 +0000
Message-ID: <195231.rc2683868152@nixpkgs.nixlore.dev>
In-Reply-To: <195231.rc2678010764@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev> <195231.rc2678010764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#discussion_r2683868152
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix

Tried that but it fails to build with that:

```
error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "fetchPnpmDeps" at /home/konrad/www/nixpkgs/pkgs/by-name/vi/vikunja-desktop/package.nix:6, did you mean "fetchNpmDeps"?'
