From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add host platform to rlib hash suffix
Date: Sun, 29 Nov 2020 01:38:04 +0000
Message-ID: <105305.c735315768@nixpkgs.nixlore.dev>
In-Reply-To: <105305@nixpkgs.nixlore.dev>
References: <105305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105305#issuecomment-735315768
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason ___ is used to separate the components?

I bet someone was being cautious about pre-image attacks. Not sure if this is necessary or even sufficient, but I suppose we can leave it for now. Maybe if you want and a `TODO` asking someone to explain.
