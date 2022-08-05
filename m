From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: curl-impersonate
Date: Fri, 05 Aug 2022 09:24:04 +0000
Message-ID: <169150.c1206239384@nixpkgs.nixlore.dev>
In-Reply-To: <169150@nixpkgs.nixlore.dev>
References: <169150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169150#issuecomment-1206239384
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started packaging the firefox variant of curl-impersonate in https://github.com/ivan/nixpkgs/commits/curl-impersonate, but it has unresolved issues, including: missing the curl-impersonate `curl_ff*` wrapper scripts; PATH conflicts with `curl`; disabled tests; missing shell completions; possible issues with getting an HTTP response from some sites including archive.org. But it does sort of work and may be useful as a starting point. (Note that I have not checked the TLS fingerprint.)
