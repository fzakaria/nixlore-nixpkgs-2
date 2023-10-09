From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: switch to pypaBuildHook and fix the build
Date: Mon, 09 Oct 2023 12:31:28 +0000
Message-ID: <259962.r1664331583@nixpkgs.nixlore.dev>
In-Reply-To: <259962@nixpkgs.nixlore.dev>
References: <259962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259962#pullrequestreview-1664331583
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd recommend using the `pythonRelaxDepsHook` to make the dependency relaxation more obvious and robust.

Apart from that LGTM and works with my NK3.
