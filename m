From: "booniepepper" <booniepepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findup: init at 1.0
Date: Wed, 09 Feb 2022 06:36:08 +0000
Message-ID: <154860.c1033400911@nixpkgs.nixlore.dev>
In-Reply-To: <154860@nixpkgs.nixlore.dev>
References: <154860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154860#issuecomment-1033400911
X-GitHub-Login: booniepepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I marked `findup` as "broken" for darwin platforms with some comments on where to watch.

Most likely https://github.com/NixOS/nixpkgs/issues/86299 will get done before Zig starts supporting older macOS versions, and then this should "just work" on darwin as well.
