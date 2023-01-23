From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httrack: depend on libiconv unconditionally
Date: Mon, 23 Jan 2023 00:06:34 +0000
Message-ID: <212180.c1399648975@nixpkgs.nixlore.dev>
In-Reply-To: <212180@nixpkgs.nixlore.dev>
References: <212180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212180#issuecomment-1399648975
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't get this part. If they only support Darwin, then `optional isDarwin` seems to make even less sense?

Oh yes, good point.

e.g. if they only support ~Darwin, or only~ Darwin and Linux.
