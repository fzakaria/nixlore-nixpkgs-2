From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets.plugins.{alternative,copyartifacts}: fix evaluation
Date: Mon, 18 Jan 2021 08:38:13 +0000
Message-ID: <109679.c762083046@nixpkgs.nixlore.dev>
In-Reply-To: <109679@nixpkgs.nixlore.dev>
References: <109679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109679#issuecomment-762083046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Commit 8c5d371 apparently did not confirm that all its alterations resulted in evaluatable expressions, meaning that these files became unevaluatable

Thats because it is not evaluated by ofborg. 

@siraben
