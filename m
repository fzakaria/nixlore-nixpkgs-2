From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellar-core: 0.5.1 -> 17.0.0
Date: Mon, 24 May 2021 05:11:16 +0000
Message-ID: <123294.c846742084@nixpkgs.nixlore.dev>
In-Reply-To: <123294@nixpkgs.nixlore.dev>
References: <123294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123294#issuecomment-846742084
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point everything seems fine (it builds with a reliable hash, it runs), except the version `stellar-core` thinks it is at is wrong, probably due to the removal of `.git` (which is where the hash failures came from). It tells you it's at version 0.1. Looking for a workaround now.
