From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pscale: 0.89.0 -> 0.90.0
Date: Sun, 27 Mar 2022 15:11:43 +0000
Message-ID: <165916.c1079950732@nixpkgs.nixlore.dev>
In-Reply-To: <165916@nixpkgs.nixlore.dev>
References: <165916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165916#issuecomment-1079950732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we should wrap the executable with that variable?

Yes, please. You can't do much wrong compiling a go binary.

or we set the variables to suppress the warning https://github.com/planetscale/cli/blob/70602e69214dc22e4a9913b064d73592787a29a6/internal/cmd/root.go#L73-L77
