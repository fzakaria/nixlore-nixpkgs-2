From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.black: Move optional deps to passthru
Date: Thu, 22 Sep 2022 20:37:19 +0000
Message-ID: <192462.c1255523545@nixpkgs.nixlore.dev>
In-Reply-To: <192462@nixpkgs.nixlore.dev>
References: <192462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192462#issuecomment-1255523545
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> People expecting blackd to work will be surprised that they need to install the extra dependencies to get this working again.

I've never seen an optional dependency used in an entry point. Does the optional dependency need to be available at installation for it to be created, or will it be created anyway and simply fail at runtime because of a missing dependency?

Regardless, I'm positive to this PR.
