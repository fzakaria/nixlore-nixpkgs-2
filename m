From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: remove hardcoded certificate path for curl
Date: Tue, 09 Feb 2021 22:31:22 +0000
Message-ID: <112580.r587078769@nixpkgs.nixlore.dev>
In-Reply-To: <112580@nixpkgs.nixlore.dev>
References: <112580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112580#pullrequestreview-587078769
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested the build on MacOS, it all went well.
It's weird, I've been using elixir on MacOS for a while and never had a problem.
I guess everytime, the package was being fetched as a built binary from nixpkgs binary cache.
I'm not sure about curl's default behavior though, I would like somebody else's opinion on that.

Reviewed-by: happysalada <happysalada@users.noreply.github.com>
