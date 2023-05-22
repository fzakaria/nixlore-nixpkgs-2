From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: petsc: quick tests failing
Date: Mon, 22 May 2023 13:08:43 +0000
Message-ID: <229328.c1557192837@nixpkgs.nixlore.dev>
In-Reply-To: <229328@nixpkgs.nixlore.dev>
References: <229328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229328#issuecomment-1557192837
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that the PETSc's test suite fails because of messages by MPI implementation complaining about disabled networking.
