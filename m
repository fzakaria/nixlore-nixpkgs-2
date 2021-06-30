From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 103: zettlr-1.7.5: 1 advisory [6.1]
Date: Wed, 30 Jun 2021 10:00:11 +0000
Message-ID: <128438.c871264640@nixpkgs.nixlore.dev>
In-Reply-To: <128438@nixpkgs.nixlore.dev>
References: <128438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128438#issuecomment-871264640
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfmoraes Please go ahead. Despite 20.09 being EOL, it still runs on many systems and support can continue on a best effort basis. So if you are inclined to backport the update, it is still appreciated.

Technically, it means basically to update the version and the checksum, build it, and test it. If there is more about it than this, it is usually a sign for a not-so-nonbreaking-change and should be thought over.
