From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Archive the nixpkgs-channels repository
Date: Fri, 02 Oct 2020 08:52:12 +0000
Message-ID: <99257.c702608643@nixpkgs.nixlore.dev>
In-Reply-To: <99257@nixpkgs.nixlore.dev>
References: <99257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99257#issuecomment-702608643
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding of the plan:
1. Stop pushing 20.09 to nixpkgs-channels repo (without changing anything else) and remove those branches from it.  This step should be done **before** 20.09 is released, so it can be considered a blocker.
2. Wait until 20.03 is officially unsupported and thus it (and all older) won't be getting many updates anymore.  (could be e.g. around the end of 2020 already)
3. Archive the repo.
