From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-homed support
Date: Mon, 10 Jan 2022 11:59:22 +0000
Message-ID: <91243.c1008805745@nixpkgs.nixlore.dev>
In-Reply-To: <91243@nixpkgs.nixlore.dev>
References: <91243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91243#issuecomment-1008805745
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the docs on this, it seems like a necessity for single-password logins, and quite possibly the future of booting encrypted Linux installations, but I struggle to see how it would be reconciled with the concept of declarative user management.

This seems to have a concept of "updating" users according to what information about them changed since the last time we decrypted their home directory. The records are also encrypted via `homectl`, which only appears to have an imperative interface. Is this not inherently incompatible with declarative management in NixOS?
