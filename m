From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Tue, 25 Apr 2023 13:47:26 +0000
Message-ID: <227401.c1521821516@nixpkgs.nixlore.dev>
In-Reply-To: <227401@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#issuecomment-1521821516
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On extra thing I'd just like to mention for the record, with changes like these the meaning of `services.maddy.config` is moving more and more to a meaning I'd expect from `extraConfig`. Since more and more settings are configured in a Non-overridable manner based on the settings, while `config` suggest full configurability. This is currently only applicable to a very limited number of settings, so I'm fine with it. But if more and more settings are moved to structured settings (which I'm fully in favor of), I believe `config` will need to be renamed to `extraConfig` at some point (or also implement the structured and literal config dualism known from nginx).

Good point. This is a change I could do when something like a `maddy.listeners = []` option is implemented, which would configure smtp and imap sockets.
