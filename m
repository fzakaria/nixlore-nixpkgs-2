From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Mon, 06 Jan 2025 08:15:07 +0000
Message-ID: <242084.r2531578510@nixpkgs.nixlore.dev>
In-Reply-To: <242084@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#pullrequestreview-2531578510
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Thanks for your patience!

> I did run the test when twiddling the v.default stuff and that did fulfill the test

Weird, `v.default` will always error when evaluating the module, regardless of what config options are used.

Reviewed-by: erikarvstedt <erikarvstedt@users.noreply.github.com>
