From: "PartemImperium" <PartemImperium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.generators.toINI cannot generate files without "sections"
Date: Thu, 27 Jan 2022 05:54:51 +0000
Message-ID: <107491.c1022872757@nixpkgs.nixlore.dev>
In-Reply-To: <107491@nixpkgs.nixlore.dev>
References: <107491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107491#issuecomment-1022872757
X-GitHub-Login: PartemImperium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its not ideal and kinda feels like a hack but if you don't need support for sections at all you can use generators.toKeyValue. toINI uses that inside a section. But if you need support for sections in the same file as section-less we would have to implement one of the above suggestions.
