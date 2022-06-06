From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Operation not permitted` from prometheus.exporters.smartctl
Date: Mon, 06 Jun 2022 11:23:27 +0000
Message-ID: <176524.c1147341764@nixpkgs.nixlore.dev>
In-Reply-To: <176524@nixpkgs.nixlore.dev>
References: <176524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176524#issuecomment-1147341764
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, that looks like the problem. That would mean they share the same priority, so we should likely try going down to 50 with the override.
