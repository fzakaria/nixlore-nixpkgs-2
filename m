From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: make sure hydra builds zeroad-unwrapped
Date: Mon, 09 Aug 2021 22:05:31 +0000
Message-ID: <133289.c895582050@nixpkgs.nixlore.dev>
In-Reply-To: <133289@nixpkgs.nixlore.dev>
References: <133289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133289#issuecomment-895582050
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The separation had already happened, it's just that the wrong package was configured to be built by hydra. It should only build zeroad-unwrapped. I think I configured it to do so, but I'm not a 100% certain.
