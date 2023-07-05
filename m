From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix outdated contributing to documentation
Date: Wed, 05 Jul 2023 13:19:49 +0000
Message-ID: <241656.r1514493143@nixpkgs.nixlore.dev>
In-Reply-To: <241656@nixpkgs.nixlore.dev>
References: <241656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241656#pullrequestreview-1514493143
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jtojnar got most of it, but there's a few more things:

- `{=include=}` code blocks in the `manual` processor
  - `{=include=} options` is a bit of a beast since it interacts with `nixosOptionsDoc`
- headings in examples and figures create anchors, not just a title caption
- the `[Ctrl]{.keycap}` span was apparently never documented

also not quite sure we can still reasonably call our docs language CommonMark at this point, it's much closer to MyST now?
