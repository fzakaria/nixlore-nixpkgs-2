From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] sope: 5.3.0 -> 5.4.0
Date: Sun, 26 Dec 2021 14:25:13 +0000
Message-ID: <152233.c1001190852@nixpkgs.nixlore.dev>
In-Reply-To: <152233@nixpkgs.nixlore.dev>
References: <152233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152233#issuecomment-1001190852
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone cares for the justification why this was backported: this fixes bugs such as "mail: don't lowercase href/action/formaction attribute value", which is exactly what it sounds like.
