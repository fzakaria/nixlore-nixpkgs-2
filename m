From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Waf: refactor
Date: Tue, 08 Aug 2023 13:33:24 +0000
Message-ID: <243758.c1669628798@nixpkgs.nixlore.dev>
In-Reply-To: <243758@nixpkgs.nixlore.dev>
References: <243758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243758#issuecomment-1669628798
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that ofborg's build log indicates that waf's propagated python is not necessarily the python that the host machine is capable of executing. IMO it'll be pretty hard to debug this with ofborg like this, and you'd likely have to do that locally.
