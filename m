From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python35: add EOL announcement
Date: Mon, 08 Jun 2020 07:43:31 +0000
Message-ID: <89761.c640427502@nixpkgs.nixlore.dev>
In-Reply-To: <89761@nixpkgs.nixlore.dev>
References: <89761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89761#issuecomment-640427502
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yey, it trips ofborg, but there should be no more references to `python35` once https://github.com/NixOS/nixpkgs/pull/89755 is merged, so ofborg should not evaluate this far in any other PR. Don' t know about Hydra, but local evaluations should not fail as it only prints the warning, pretty much as with the mlocate service.
