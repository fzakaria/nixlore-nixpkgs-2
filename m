From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: init at 1.0.5
Date: Fri, 22 Jul 2022 12:47:47 +0000
Message-ID: <182358.c1192538183@nixpkgs.nixlore.dev>
In-Reply-To: <182358@nixpkgs.nixlore.dev>
References: <182358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182358#issuecomment-1192538183
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another question: `kanata` can run command if `cmd` feature is enabled, which is not by default. Should we enable it at compile time?

Quoting the author from release notes:
> (The `cmd` feature) is restricted behind conditional compilation because I consider the action to be a security risk that should be explicitly opted into and completely forbidden by default

However, even if `cmd` feature is enabled at compile time, to actually use this feature, a flag needs to be enabled in the config file.
IMO, for simplicity, we can enable the `cmd` feature at compile time(, which I have not done in this pr).

What do you think?
