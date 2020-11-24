From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] Staging next
Date: Tue, 24 Nov 2020 21:03:49 +0000
Message-ID: <104781.c733231942@nixpkgs.nixlore.dev>
In-Reply-To: <104781@nixpkgs.nixlore.dev>
References: <104781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104781#issuecomment-733231942
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sigh. This was the issue spidermonkey_78 had before my fix. That got fixed by using a symlink, and now this one complains with a symlink. OK, next patch, a copy instead. Yet another stdenv rebuild...

Also just now aborted all builds on staging-next.
