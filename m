From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable tests
Date: Fri, 29 Apr 2022 10:50:08 +0000
Message-ID: <170828.c1113168058@nixpkgs.nixlore.dev>
In-Reply-To: <170828@nixpkgs.nixlore.dev>
References: <170828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170828#issuecomment-1113168058
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder how much issues we'll catch with the tests, and also if we may want to run the tests separately from the build (to prevent stalling other subsequent builds during the long testing phase).

If at some point (I don't think this is currently the case) the test phase is fully separated from the build phase wouldn't this make sense for every package?
