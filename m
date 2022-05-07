From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Enable crash reporter by default.
Date: Sat, 07 May 2022 09:24:57 +0000
Message-ID: <171900.c1120173980@nixpkgs.nixlore.dev>
In-Reply-To: <171900@nixpkgs.nixlore.dev>
References: <171900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171900#issuecomment-1120173980
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we previously didn't enable it by default because we had no debug symbols. This changed quite recently and if we now produce meaningful reports then we should ideally enable the crash reporter.

cc @oxalica, who I think has some experience with the crash reporter.
