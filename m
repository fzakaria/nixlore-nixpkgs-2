From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postfix: systemd sandbox
Date: Fri, 17 Jul 2020 13:43:47 +0000
Message-ID: <93305.c660114865@nixpkgs.nixlore.dev>
In-Reply-To: <93305@nixpkgs.nixlore.dev>
References: <93305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93305#issuecomment-660114865
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fixup changes loosen up rules to allow more general actions.

@peti:
- mailing lists (mailman3) deliver mail by lmtp (tcp or unix socket). This should not be blocked by the current rules. Are other mailinglists using something not allowed yet?
- are "reflector scripts" just forwarding mailservers? If yes, I don't see why this should not work.
- "any other mail service that needs resources other than Postfix itself" can you provide examples? So that I can loosen up the ruleset accordingly
