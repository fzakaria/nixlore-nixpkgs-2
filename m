From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shards: 0.10.0 -> 0.11.0
Date: Wed, 10 Jun 2020 14:42:34 +0000
Message-ID: <89863.c642055758@nixpkgs.nixlore.dev>
In-Reply-To: <89863@nixpkgs.nixlore.dev>
References: <89863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89863#issuecomment-642055758
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the new lock format actually is really nice, we can now do offline conversions of locks and with IFD we don't even need `crystal2nix` anymore.
I made little hacky transformer at https://gist.github.com/manveru/b04081bc29036f64587b4fa3d57daa0d that you can try
