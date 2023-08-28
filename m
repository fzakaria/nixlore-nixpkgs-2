From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc-gitology: init at unstable-2023-06-22
Date: Mon, 28 Aug 2023 17:33:52 +0000
Message-ID: <252010.c1696079498@nixpkgs.nixlore.dev>
In-Reply-To: <252010@nixpkgs.nixlore.dev>
References: <252010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252010#issuecomment-1696079498
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I haven't included `git` or any of the runtime dependencies in this package. My understanding is that the scripts are meant to use the version of `git` that a user has installed. Does that sound OK, or should I add `git` to the runtime dependencies here?
