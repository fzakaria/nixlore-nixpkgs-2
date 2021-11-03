From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build asciidoctor because nokogiri misses libxml2
Date: Wed, 03 Nov 2021 20:48:53 +0000
Message-ID: <144493.c960024029@nixpkgs.nixlore.dev>
In-Reply-To: <144493@nixpkgs.nixlore.dev>
References: <144493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144493#issuecomment-960024029
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I noticed this issue in staging-next but didn't have time to diagnose before it landed. I'm bisecting it but it's very slow because a darwin bootstrap takes about 8 hours on my humble hardware. Hopefully I will find the culprit soon.
