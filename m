From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add muldefs to ldFlags, and fix GHC targetPrefix on android
Date: Fri, 23 Sep 2022 19:00:10 +0000
Message-ID: <192633.c1256570378@nixpkgs.nixlore.dev>
In-Reply-To: <192633@nixpkgs.nixlore.dev>
References: <192633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192633#issuecomment-1256570378
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And then replace every `${targetConfig}-` with `${targetPrefix}`.
