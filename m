From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/check-meta: change to allowlist and blocklist
Date: Tue, 23 Feb 2021 14:44:01 +0000
Message-ID: <114127.r596410794@nixpkgs.nixlore.dev>
In-Reply-To: <114127@nixpkgs.nixlore.dev>
References: <114127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114127#pullrequestreview-596410794
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good. One way we could merge it right away is by falling back to the old names if the new names are not present. It would not throw / warn, but it would get us a step further.

Reviewed-by: grahamc <grahamc@users.noreply.github.com>
