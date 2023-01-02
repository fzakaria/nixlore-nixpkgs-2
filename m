From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] famistudio: 4.0.4 -> 4.0.6
Date: Mon, 02 Jan 2023 14:05:25 +0000
Message-ID: <207251.c1368974637@nixpkgs.nixlore.dev>
In-Reply-To: <207251@nixpkgs.nixlore.dev>
References: <207251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207251#issuecomment-1368974637
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why it thinks darwin.builder is relevant to this PR

Hmmm, maybe nixpkgs-review is re-using the evaluation output [from ofborg](https://gist.github.com/GrahamcOfBorg/3fd118af3224c3c727f18d02a83d5907), and 2 weeks ago supported platforms of darwin.builder is wrong (fixed in #207459) and darwin.builder likely relies on `config.system.nixos.revision` (fixed in #207902).
