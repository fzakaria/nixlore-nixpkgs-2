From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uivonim: init at 20210524
Date: Tue, 25 May 2021 08:14:19 +0000
Message-ID: <124270.c847655879@nixpkgs.nixlore.dev>
In-Reply-To: <124270@nixpkgs.nixlore.dev>
References: <124270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124270#issuecomment-847655879
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a suggestion to replace `distPhase = ";"` by `doDist = false` (but I can't find the comment in github's web ui).  This doesn't work because mkYarnPackage unconditionally overrides it with `doDist = true`.
