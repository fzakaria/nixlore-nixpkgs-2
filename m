From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.boto: fix compatibility with Python 3.10
Date: Thu, 27 Oct 2022 08:11:35 +0000
Message-ID: <197967.c1293154053@nixpkgs.nixlore.dev>
In-Reply-To: <197967@nixpkgs.nixlore.dev>
References: <197967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197967#issuecomment-1293154053
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there no upstream patch we can fetch?

No, `boto` is officially EOL and superseded by boto3. But `datalad` has yet to migrate to boto3.
