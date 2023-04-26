From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.fetchgit not deterministic when fetching submodules
Date: Wed, 26 Apr 2023 12:52:05 +0000
Message-ID: <100498.c1523368677@nixpkgs.nixlore.dev>
In-Reply-To: <100498@nixpkgs.nixlore.dev>
References: <100498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100498#issuecomment-1523368677
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any news on it? It would be great to have reproducible submodule fetch. If backward compatibility is an issue, we could add an option "enforceReproducibility", or "removeDotGit" to force it to be reproducible.
