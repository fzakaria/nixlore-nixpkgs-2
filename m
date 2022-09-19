From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: propagate libiconv on darwin
Date: Mon, 19 Sep 2022 10:44:34 +0000
Message-ID: <190093.c1250856690@nixpkgs.nixlore.dev>
In-Reply-To: <190093@nixpkgs.nixlore.dev>
References: <190093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190093#issuecomment-1250856690
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you planning to remove the unnecessary `libiconv` from packages after this PR is in master?

Yes, shouldn't be too many (since most packages use `buildRustPackage`, I'll only have to touch packages that use the setup hooks *and* support Darwin, so I don't suspect a lot).

Might be better to just do it in this PR? Do you suggest not doing so only because we can get feedback from OfBorg, or...?
