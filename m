From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcc: 0.23.0 -> 0.24.0
Date: Sat, 15 Jan 2022 08:09:55 +0000
Message-ID: <155080.r853526744@nixpkgs.nixlore.dev>
In-Reply-To: <155080@nixpkgs.nixlore.dev>
References: <155080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155080#pullrequestreview-853526744
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Switch to vendored libbpf because latest release is too old for bcc.

confirmed :/
I guess it's simpler that way and it's not worth wasting time fighting this... This one doesn't look like easy to workaround.


I've rebuilt and tested some programs on x64_64, no problem.

Reviewed-by: martinetd <martinetd@users.noreply.github.com>
