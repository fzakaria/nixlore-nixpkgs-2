From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Sun, 05 Dec 2021 12:51:23 +0000
Message-ID: <140774.c986224787@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-986224787
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can just make bin output a no-op on aarch64-darwin until it's fixed?
