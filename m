From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: Determine offline whether renewal is due
Date: Mon, 01 Mar 2021 20:42:40 +0000
Message-ID: <114752.r601146360@nixpkgs.nixlore.dev>
In-Reply-To: <114752@nixpkgs.nixlore.dev>
References: <114752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114752#pullrequestreview-601146360
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. Small comment on the complexity of one of the conditional checks. I think using some if statements instead of relying on returncode + pipefail behaviour (which not everyone may understand) would be worth the extra complexity for better readability. I'll leave it up to you.

Reviewed-by: m1cr0man <m1cr0man@users.noreply.github.com>
