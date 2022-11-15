From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crosvm: 104.0 -> 107.1
Date: Tue, 15 Nov 2022 12:56:40 +0000
Message-ID: <193746.c1315272672@nixpkgs.nixlore.dev>
In-Reply-To: <193746@nixpkgs.nixlore.dev>
References: <193746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193746#issuecomment-1315272672
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this to the latest crosvm, and backported a patch that fixes the sandboxing issue, but there's a new problem, which is that it doesn't build for aarch64.
