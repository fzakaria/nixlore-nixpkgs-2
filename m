From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: set default to 0.16
Date: Wed, 23 Aug 2023 20:46:14 +0000
Message-ID: <245704.c1690614353@nixpkgs.nixlore.dev>
In-Reply-To: <245704@nixpkgs.nixlore.dev>
References: <245704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245704#issuecomment-1690614353
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since wlroots is such an unstable beast, shouldn't we require explicit versioning? (each expr using wlroots should use wlroots_\<ver>)
