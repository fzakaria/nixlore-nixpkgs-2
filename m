From: "nthorne" <nthorne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] conan: mark insecure
Date: Mon, 27 Jun 2022 06:03:44 +0000
Message-ID: <178400.r1019647206@nixpkgs.nixlore.dev>
In-Reply-To: <178400@nixpkgs.nixlore.dev>
References: <178400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178400#pullrequestreview-1019647206
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is fine as there are no vulnerabilities already set on pyjwt. If it were, I think you'd have to append this CVE to the attribute's list and then replace the attribute.

Reviewed-by: nthorne <nthorne@users.noreply.github.com>
