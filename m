From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix nested calls to extendDerivation
Date: Fri, 01 Oct 2021 00:22:23 +0000
Message-ID: <140051.c931797475@nixpkgs.nixlore.dev>
In-Reply-To: <140051@nixpkgs.nixlore.dev>
References: <140051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140051#issuecomment-931797475
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried to run nixpkgs-review but gave after all but four packages were built (one being an unfree package that requires manual download of an assets package, and two of them being einops that got stuck running its test suite and just sched_yield'd in a loop for hours until it got killed). that's about all we can do i think, so ready for actual review?
