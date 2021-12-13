From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2021-44228 (Apache log4j) tracking issue
Date: Mon, 13 Dec 2021 13:22:10 +0000
Message-ID: <150288.c992471550@nixpkgs.nixlore.dev>
In-Reply-To: <150288@nixpkgs.nixlore.dev>
References: <150288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150288#issuecomment-992471550
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to hook a scanner like `https://github.com/mergebase/log4j-detector` into some postInstall-Hook for all packages depending on JDK? Or maybe directly into Hydra?
