From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: interception-tools does not function whatsoever
Date: Thu, 11 Aug 2022 06:48:25 +0000
Message-ID: <185967.c1211610356@nixpkgs.nixlore.dev>
In-Reply-To: <185967@nixpkgs.nixlore.dev>
References: <185967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185967#issuecomment-1211610356
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the service isn't `udevmon`, it's `interception-tools.service`. but just passing `-f`, restarting the service and doing something that should work should produce all the log message you'd ever expect to see from it failing
