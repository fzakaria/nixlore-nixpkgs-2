From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move GCE config to google-guest-agent
Date: Fri, 11 Feb 2022 07:14:06 +0000
Message-ID: <150837.c1035935309@nixpkgs.nixlore.dev>
In-Reply-To: <150837@nixpkgs.nixlore.dev>
References: <150837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150837#issuecomment-1035935309
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, strange. The https://github.com/NixOS/nixpkgs/pull/148467 revert
(backported to 21.11 via https://github.com/NixOS/nixpkgs/pull/148936)
should have fixed the agent startup failure. It looks like we have
another problem here. That's unrelated to this PR though.

Could you open a new issue w/ the full error logs?
