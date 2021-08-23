From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] binutils: 2.35.1 -> 2.38
Date: Mon, 23 Aug 2021 00:35:06 +0000
Message-ID: <134917.c903360160@nixpkgs.nixlore.dev>
In-Reply-To: <134917@nixpkgs.nixlore.dev>
References: <134917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134917#issuecomment-903360160
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should use substituteInPlace instead of sed to get a warning if something no longer matches.

Alright, made it use `substituteInPlace` everywhere.
