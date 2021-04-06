From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: 3.14.2 -> 3.14.4
Date: Tue, 06 Apr 2021 06:29:14 +0000
Message-ID: <118596.c813860418@nixpkgs.nixlore.dev>
In-Reply-To: <118596@nixpkgs.nixlore.dev>
References: <118596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118596#issuecomment-813860418
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! Regarding hex_core it looks like it was removed as a dependency some time ago and is now vendored with rebar3 ( https://github.com/erlang/rebar3/commit/209c02ec57c2cc3207ee0174c3af3675b8dc8f79#diff-54d206794bbd7299616a51ef468c2aa8a076534de1d98d1786b1ea5abe7776f0 )
