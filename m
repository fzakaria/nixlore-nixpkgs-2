From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "cmake: only set output paths with multiple outputs"
Date: Wed, 15 Jul 2020 05:49:56 +0000
Message-ID: <92298.c658560039@nixpkgs.nixlore.dev>
In-Reply-To: <92298@nixpkgs.nixlore.dev>
References: <92298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92298#issuecomment-658560039
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it turns out the `shareDocName` was always a local variable so https://github.com/NixOS/nixpkgs/pull/91277 could not have fixed it.
