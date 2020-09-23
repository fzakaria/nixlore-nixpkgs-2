From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow specifying a `recursionLimit` for `toPretty`
Date: Wed, 23 Sep 2020 13:34:45 +0000
Message-ID: <98477.c697367848@nixpkgs.nixlore.dev>
In-Reply-To: <98477@nixpkgs.nixlore.dev>
References: <98477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98477#issuecomment-697367848
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like, the `__pretty` argument was explicitly designed to avoid this kind of scenario, and now we are moving in a direction I’m very uncomfortable with. For my taste the function is already twice as long as it should be, even before this change.
