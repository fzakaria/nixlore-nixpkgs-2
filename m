From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: add aarch64-darwin as a supportedSystem
Date: Mon, 31 May 2021 09:56:43 +0000
Message-ID: <124887.c851374157@nixpkgs.nixlore.dev>
In-Reply-To: <124887@nixpkgs.nixlore.dev>
References: <124887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124887#issuecomment-851374157
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI: well, I think 99% of evaluation errors would be caught be the `ofborg-eval` phase that also computes the rebuild amounts.  Adding aarch64-darwin there shouldn't be complicated, I think... it will increase the costs of running it.
