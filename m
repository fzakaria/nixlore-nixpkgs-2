From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 22.1.4 -> 22.1.5
Date: Wed, 10 Aug 2022 16:35:14 +0000
Message-ID: <185699.c1210967800@nixpkgs.nixlore.dev>
In-Reply-To: <185699@nixpkgs.nixlore.dev>
References: <185699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185699#issuecomment-1210967800
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra doesn't test much relevant things, and `staging` branch normally isn't built (immediately).  But getting further, into the the next `staging-next` iteration will create binaries and allow easier testing by people.  Either way, patch bumps like this one shouldn't be problematic.
