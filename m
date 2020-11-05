From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 94: archiver-3.3.2: 1 advisory [5.5]
Date: Thu, 05 Nov 2020 04:37:10 +0000
Message-ID: <100296.c722136249@nixpkgs.nixlore.dev>
In-Reply-To: <100296@nixpkgs.nixlore.dev>
References: <100296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100296#issuecomment-722136249
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to changelog, this was fixed in archiver-3.3.2

8217ed3 Prevent arbitrary file overwrite via path traversal (Zip Slip attack)
https://github.com/mholt/archiver/releases/tag/v3.3.2

This is a false positive.
