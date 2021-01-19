From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitAndTools.git-annex-metadata-gui fails to build on latest master
Date: Tue, 19 Jan 2021 11:51:00 +0000
Message-ID: <108588.c762792983@nixpkgs.nixlore.dev>
In-Reply-To: <108588@nixpkgs.nixlore.dev>
References: <108588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108588#issuecomment-762792983
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like git-annex-metadata-gui is incompatible with the JSON interface of the most recent version of git-annex. You should file an upstream issue and then we could mark the package as broken in Nixpkgs. I doubt this will be fixed since @alpernebbi is not working on git-annex-metadata-gui anymore.
