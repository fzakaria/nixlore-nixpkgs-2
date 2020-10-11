From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todosrht: 0.61.11 -> 0.62.1
Date: Sun, 11 Oct 2020 19:00:36 +0000
Message-ID: <100248.c706752256@nixpkgs.nixlore.dev>
In-Reply-To: <100248@nixpkgs.nixlore.dev>
References: <100248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100248#issuecomment-706752256
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one, it just isn't used in `updateScript`. I forgot the reason why I didn't add the attribute, probably didn't know that was being used when I first included the PR or didn't know how it worked.

Though as I was writing one reason was probably because using the `update.sh` won't work by default, because it does all derivations by default, not one by one.

Ah, another reason was because `buildGoModule` was a fixed output derivation, which I didn't include into the update script by default, which would cause problems if not changed sometimes.
