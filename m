From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sentry-cli: init at 1.66.0
Date: Tue, 08 Jun 2021 18:27:48 +0000
Message-ID: <126228.c856997129@nixpkgs.nixlore.dev>
In-Reply-To: <126228@nixpkgs.nixlore.dev>
References: <126228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126228#issuecomment-856997129
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue only appears when the build is sandboxed. It looks like the build system is fetching the sources to openssl itself.
