From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable checkMeta by default again
Date: Sun, 02 Oct 2022 13:35:22 +0000
Message-ID: <194058.c1264645805@nixpkgs.nixlore.dev>
In-Reply-To: <194058@nixpkgs.nixlore.dev>
References: <194058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194058#issuecomment-1264645805
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it be sufficient to allow extra arguments in meta and enforce checks only on well-defined keys used throughout nixpkgs?

Upon reflection I don't think this is a good idea.  The main use I've had of the meta checks in the past has actually been catching misspelled keys.  So I think we really need a config option with an allow list of unrecognized meta checks.
