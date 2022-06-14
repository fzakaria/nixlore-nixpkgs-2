From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuild: put findutils in nativeBuildInputs explicitly
Date: Tue, 14 Jun 2022 21:24:46 +0000
Message-ID: <177682.r1006599732@nixpkgs.nixlore.dev>
In-Reply-To: <177682@nixpkgs.nixlore.dev>
References: <177682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177682#pullrequestreview-1006599732
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems sensible to me. Other packages may run into this as well, maybe. But in general I'd expect (hope?) build scripts to be somewhat conservative in what tooling features they expect.

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
