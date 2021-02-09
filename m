From: "ddfisher" <ddfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: remove hardcoded certificate path for curl
Date: Tue, 09 Feb 2021 22:41:00 +0000
Message-ID: <112580.c776293079@nixpkgs.nixlore.dev>
In-Reply-To: <112580@nixpkgs.nixlore.dev>
References: <112580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112580#issuecomment-776293079
X-GitHub-Login: ddfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yeah -- I think calling curl from elixir might not be that common. I encountered the problem when building a dependency with an `erlang.mk` file which used curl to fetch subdependencies. curl failed (silently), which made the build mysteriously fail.
