From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Thu, 08 Apr 2021 07:20:40 +0000
Message-ID: <115011.c815517306@nixpkgs.nixlore.dev>
In-Reply-To: <115011@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#issuecomment-815517306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i suppose the problem is the `not a git repository: .git` part, but I don't know what that's supposed to mean.

Nix strips the .git directory to make the tarballs reproducible. Can you overwrite the version detection with the version number? Maybe we need to patch this so that the version number is hardcoded or read from an environment variable. Last option would be to leave the git directory in the download.
