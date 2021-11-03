From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: bypass environment variables from ld.so
Date: Wed, 03 Nov 2021 13:38:20 +0000
Message-ID: <143842.c959099043@nixpkgs.nixlore.dev>
In-Reply-To: <143842@nixpkgs.nixlore.dev>
References: <143842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143842#issuecomment-959099043
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need this PR after #144098 was merged?

I'd say that's unrelated. KDE's systemdBoot is not enabled by default (and so does upstream). We should have this PR to fix the case of NOT using systemdBoot.
