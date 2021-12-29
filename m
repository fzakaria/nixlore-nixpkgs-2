From: "max-niederman" <max-niederman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perseus-cli: init at 0.3.0
Date: Wed, 29 Dec 2021 22:03:19 +0000
Message-ID: <152595.c1002792212@nixpkgs.nixlore.dev>
In-Reply-To: <152595@nixpkgs.nixlore.dev>
References: <152595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152595#issuecomment-1002792212
X-GitHub-Login: max-niederman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now works without `wasm-pack` installed seperately. Unfortunately, it does still rely on an ambient `rustc` which supports `wasm32-unknown-unknown`, but I'm not sure much can be done to fix that.
