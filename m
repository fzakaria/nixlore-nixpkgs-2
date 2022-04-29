From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable tests
Date: Fri, 29 Apr 2022 05:26:13 +0000
Message-ID: <170828.c1112888371@nixpkgs.nixlore.dev>
In-Reply-To: <170828@nixpkgs.nixlore.dev>
References: <170828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170828#issuecomment-1112888371
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do agree that it's useful to run tests. Still kinda have a feeling that if we have (at some point) a dozen packages in the bootstrapping that all take 15 minutes, it'll severely increase the time to build stdenv for everyone. Also because they'll probably all build sequential too.

I wonder how much issues we'll catch with the tests, and also if we may want to run the tests separately from the build (to prevent stalling other subsequent builds during the long testing phase).

Just some thoughts, feel free to ignore :)
