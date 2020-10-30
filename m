From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kmail is broken on master
Date: Fri, 30 Oct 2020 19:04:29 +0000
Message-ID: <102167.c719741401@nixpkgs.nixlore.dev>
In-Reply-To: <102167@nixpkgs.nixlore.dev>
References: <102167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102167#issuecomment-719741401
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed kdiagram is broken with qt515 and not with qt514.. but we will _not_ bring down all other kdeApplications and frameworks to qt514. The fix is a simple version bump (included in #101369) .
