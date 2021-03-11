From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 11 Mar 2021 23:06:26 +0000
Message-ID: <112477.c797110129@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-797110129
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson that mobilizon module is looking great!
The elixir formating thing looks amazing. You should definitely open a PR for it.

Here are my comments.
- I like where you are going with runtime.exs. However I personally use it with environment variables. I'm not sure why mobilizon is not using it like that, but I think it would be more common to have env vars in there (not sure though). I don't know if many packages will actually require to build a runtime.exs. I would like some more opinions on that. (it doesn't change the fact that your elixir format thing is great and nixpkgs should have it!)
- You are right about the COOKIE.
- You are right about the bat file.

I'm not sure I understand your point about copying the wrapper and pointing to the wrong location. The wrapper has an absolute path `/tmp` so it shouldn't point to a different location?
