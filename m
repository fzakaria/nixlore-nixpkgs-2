From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wine64: improve Darwin support
Date: Fri, 22 Apr 2022 13:37:34 +0000
Message-ID: <160256.c1106524885@nixpkgs.nixlore.dev>
In-Reply-To: <160256@nixpkgs.nixlore.dev>
References: <160256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160256#issuecomment-1106524885
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `meta.hydraPlaftorms` does not exclude transitively, contrary to `meta.platforms`. It sounds counter-intuitive, but it's just implemented in a very different way.

Ah, well then. I’ll push a change to Wine to disable Vulkan by default on Darwin to avoid the Hydra build failures.
