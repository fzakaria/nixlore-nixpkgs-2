From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: Note exta dependencies when built with older Luas
Date: Sat, 14 May 2022 12:22:07 +0000
Message-ID: <172931.c1126706345@nixpkgs.nixlore.dev>
In-Reply-To: <172931@nixpkgs.nixlore.dev>
References: <172931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172931#issuecomment-1126706345
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto `lua-zlib` being broken was also noted in other PRs but people were having trouble trying to figure out how to handle it, partly because there were 4 different things broken: the Lua binary wrapper, these dependencies, the zlib build breakage, and compat53 having the wrong max version. This PR was to pick off one of those. #172749 is handling another. The zlib thing should be fixed separately, and yes I suppose that needs better testing.
