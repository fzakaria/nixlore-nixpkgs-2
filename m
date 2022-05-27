From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openldap: 2.4.58 -> 2.6.2
Date: Fri, 27 May 2022 23:02:53 +0000
Message-ID: <173439.c1140092613@nixpkgs.nixlore.dev>
In-Reply-To: <173439@nixpkgs.nixlore.dev>
References: <173439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173439#issuecomment-1140092613
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, just tried that and it does the trick. Might be worth adding to the changelog or, if we want to be fancy, as a warning in the NixOS module if loading pw-argon2 is attempted.
