From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mix release closure size
Date: Sun, 06 Jun 2021 08:57:13 +0000
Message-ID: <125885.c855364381@nixpkgs.nixlore.dev>
In-Reply-To: <125885@nixpkgs.nixlore.dev>
References: <125885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125885#issuecomment-855364381
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Since `buildMix` also copies everything into `$out/lib/erlang/lib` you probably don't need to set `stripDebugList`?
