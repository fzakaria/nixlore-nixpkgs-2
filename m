From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Sun, 31 Jul 2022 09:56:56 +0000
Message-ID: <183072.c1200390867@nixpkgs.nixlore.dev>
In-Reply-To: <183072@nixpkgs.nixlore.dev>
References: <183072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183072#issuecomment-1200390867
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: ah, maybe this `throw` will drop everything, but that's the same point like for `abort`. Though maybe it will be OK-ish, **if** it's cheap enough.

Won't ofborg CI also fail loudly for any PR that creates a collision?
