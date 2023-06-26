From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] seafile-client: 8.0.7 -> 9.0.2
Date: Mon, 26 Jun 2023 10:13:57 +0000
Message-ID: <223575.c1607151475@nixpkgs.nixlore.dev>
In-Reply-To: <223575@nixpkgs.nixlore.dev>
References: <223575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223575#issuecomment-1607151475
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing that out!
I've locked the `libsearpc` package to a commit because the upstream (ab)uses the `tags`.

The `seafile-shared` was just an addition of the version, so I hope that one won't change.
