From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Staging next gnome python
Date: Mon, 31 Jan 2022 13:26:47 +0000
Message-ID: <157516.c1025738315@nixpkgs.nixlore.dev>
In-Reply-To: <157516@nixpkgs.nixlore.dev>
References: <157516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157516#issuecomment-1025738315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are import checks needed when there are tests? Those should already check that libraries can be imported.

Yeah, we added them for simplicity and to check if checkInputs shadows some imports.
