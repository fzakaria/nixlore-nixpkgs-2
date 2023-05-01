From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarball job: tag both derivations as big-parallel
Date: Mon, 01 May 2023 08:23:30 +0000
Message-ID: <229132.c1529478791@nixpkgs.nixlore.dev>
In-Reply-To: <229132@nixpkgs.nixlore.dev>
References: <229132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229132#issuecomment-1529478791
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might still be in trouble in case two tarball jobs align on the same machine in the most expensive phase.
