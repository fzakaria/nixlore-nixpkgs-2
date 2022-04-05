From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma: 3.11.0 -> 3.12.0
Date: Tue, 05 Apr 2022 15:00:22 +0000
Message-ID: <167353.c1088826444@nixpkgs.nixlore.dev>
In-Reply-To: <167353@nixpkgs.nixlore.dev>
References: <167353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167353#issuecomment-1088826444
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing why they're bundled is that we cannot update only one of them, they must come in bundle. Why they're not in the same build setup is an unfortunate decision made by Prisma ages ago...
