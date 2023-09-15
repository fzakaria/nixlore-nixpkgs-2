From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.debugpy: 1.6.7.post1 -> 1.8.0
Date: Fri, 15 Sep 2023 22:54:54 +0000
Message-ID: <255379.c1721976767@nixpkgs.nixlore.dev>
In-Reply-To: <255379@nixpkgs.nixlore.dev>
References: <255379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255379#issuecomment-1721976767
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't build old 1.6.7.post1 version, since it doesn't support python 3.11, so I tried to bump it to 1.8.0 which supports it.

While building the package, tests failed with the error message `[gw1] node down: Not properly terminated`.
I saw this error message on debugpy's previous CI builds too, but their 1.8.0 CI passed. I'd appriciate any help with debugging this :)
