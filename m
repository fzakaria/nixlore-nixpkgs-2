From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Paperwork 2.0
Date: Sat, 31 Oct 2020 20:26:36 +0000
Message-ID: <102235.r521165982@nixpkgs.nixlore.dev>
In-Reply-To: <102235@nixpkgs.nixlore.dev>
References: <102235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102235#pullrequestreview-521165982
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Haha, actually I was about to start packaging 2.0, thanks for being first :-)

Just commented on a few nitpicks, but I'm wondering whether it makes sense to just build everything within one package and provide the components via multiple outputs, since everything is based on a single source tree. I think there is no other package depending on some of the Paperwork components and if there would be it would still work by referring to eg. a `.dev` output.

What do you think?

Reviewed-by: aszlig <aszlig@users.noreply.github.com>
