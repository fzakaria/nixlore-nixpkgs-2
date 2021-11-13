From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Openshot
Date: Sat, 13 Nov 2021 21:22:31 +0000
Message-ID: <144903.c968137921@nixpkgs.nixlore.dev>
In-Reply-To: <144903@nixpkgs.nixlore.dev>
References: <144903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144903#issuecomment-968137921
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> passthru should always come before meta which is always last.

Is this on the manual? `passthru` args are relatively rare (2080+), and it looks more natural to me to put passthru on the end.
