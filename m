From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rm .github/workflows/pending-*
Date: Sun, 11 Oct 2020 21:51:53 +0000
Message-ID: <100269.c706773166@nixpkgs.nixlore.dev>
In-Reply-To: <100269@nixpkgs.nixlore.dev>
References: <100269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100269#issuecomment-706773166
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These actions mess with CI status for no obvious reason.

They are needed for the editorconfig check.

> They make it harder to tell a real eval failure from a pending build.

Will be fixed by https://github.com/NixOS/ofborg/pull/527.

> The ofborg builder for darwin is not working currently, so this marks many PRs with a failed state.

No it does not.
