From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: updateScript: Default to keep-going true when using commit feature
Date: Sat, 03 Oct 2020 08:53:12 +0000
Message-ID: <99450.c703071185@nixpkgs.nixlore.dev>
In-Reply-To: <99450@nixpkgs.nixlore.dev>
References: <99450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99450#issuecomment-703071185
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds alright but we will actually need to clean the worktree on failure or the partial changes will be committed to the next changes. Which would interfere with the debugging process. But I guess one can just run the single update again.

Then we might even make keep-going the default option.
