From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby builds with modifications have mysterious build behaviour
Date: Wed, 08 Mar 2023 04:11:51 +0000
Message-ID: <220095.c1459401443@nixpkgs.nixlore.dev>
In-Reply-To: <220095@nixpkgs.nixlore.dev>
References: <220095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220095#issuecomment-1459401443
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's rebuilding baseRuby which doesn't use my overrides, because the whole description changed, isn't it? :facepalm: :facepalm: :facepalm:
I wonder if there's a way to make that more clear in the build, because that was *EXTREMELY* confusing.
