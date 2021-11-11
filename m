From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetPackage: fix nativeBuildInputs
Date: Thu, 11 Nov 2021 23:11:29 +0000
Message-ID: <145533.r804290152@nixpkgs.nixlore.dev>
In-Reply-To: <145533@nixpkgs.nixlore.dev>
References: <145533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145533#pullrequestreview-804290152
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Still okay for me, in the absence of a way to know if it breaks cross compilation. I would expect mono to be a buildInput too.

Reviewed-by: layus <layus@users.noreply.github.com>
