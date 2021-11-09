From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: give elixir services an easy way to get an iex shell (for debugging)
Date: Tue, 09 Nov 2021 13:20:54 +0000
Message-ID: <143844.c964145601@nixpkgs.nixlore.dev>
In-Reply-To: <143844@nixpkgs.nixlore.dev>
References: <143844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143844#issuecomment-964145601
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found the solution, the HOME env var needs to be defined for the original service.
I've made a PR for plausible https://github.com/NixOS/nixpkgs/pull/145192
I think we can close this issue when the PR is merged.
