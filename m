From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] helm: fix #79177 on linux
Date: Fri, 01 Oct 2021 16:30:15 +0000
Message-ID: <137146.c932377079@nixpkgs.nixlore.dev>
In-Reply-To: <137146@nixpkgs.nixlore.dev>
References: <137146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137146#issuecomment-932377079
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

don't think anything would change for darwin, at least considering that the sed script changes the value of a define called `LINUX_FACTORY_PATCH_DIRECTORY` that is only used on linux systems.
