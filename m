From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Octave packages fail to build ever since 7.1.0
Date: Fri, 13 May 2022 14:38:31 +0000
Message-ID: <168943.c1126130863@nixpkgs.nixlore.dev>
In-Reply-To: <168943@nixpkgs.nixlore.dev>
References: <168943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168943#issuecomment-1126130863
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's the exact issue. Seems like we will need to wait for upstream to fix it. How does this usually get handled @doronbehar?

Seems like we should apply to `octave` the patch:

https://savannah.gnu.org/support/download.php?file_id=53190
