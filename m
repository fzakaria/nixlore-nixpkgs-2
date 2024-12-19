From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: can't get machine FQDN when resolved is enabled
Date: Thu, 19 Dec 2024 10:43:28 +0000
Message-ID: <132646.c2553389603@nixpkgs.nixlore.dev>
In-Reply-To: <132646@nixpkgs.nixlore.dev>
References: <132646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132646#issuecomment-2553389603
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small, note if you end up here. There's a known regression ATM. Temporarily reverting https://github.com/NixOS/nixpkgs/pull/362132 should fix the issue up until we find a proper fix.
