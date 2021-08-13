From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: 12.22.4 -> 12.22.5, 14.17.4 -> 14.17.5, 16.6.1 -> 16.6.2
Date: Fri, 13 Aug 2021 03:05:08 +0000
Message-ID: <133573.c898150196@nixpkgs.nixlore.dev>
In-Reply-To: <133573@nixpkgs.nixlore.dev>
References: <133573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133573#issuecomment-898150196
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only build that times out is darwin. I've verified that the 3 nodejs versions build. I haven't tested locally that all the dependent packages do build (since it was way too many). However since this is a security issue and the rest of tests are passing I think this should be merged.
Happy to be tagged should there appear a failure on a dependent package.
