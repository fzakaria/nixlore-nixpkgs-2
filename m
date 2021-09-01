From: "Michcioperz" <Michcioperz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meilisearch: 0.9.0 -> 0.21.1
Date: Wed, 01 Sep 2021 07:45:40 +0000
Message-ID: <136353.c910027724@nixpkgs.nixlore.dev>
In-Reply-To: <136353@nixpkgs.nixlore.dev>
References: <136353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136353#issuecomment-910027724
X-GitHub-Login: Michcioperz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that any command that needs the dependencies to be fetched is enough to apply the lockfile change, for example `cargo check` or `cargo build`. I just tried with `cargo check` and the lockfile was rewritten
