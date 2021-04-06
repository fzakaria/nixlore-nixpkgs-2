From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: build it from source
Date: Tue, 06 Apr 2021 21:15:47 +0000
Message-ID: <116758.c814444944@nixpkgs.nixlore.dev>
In-Reply-To: <116758@nixpkgs.nixlore.dev>
References: <116758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116758#issuecomment-814444944
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@headius looks like Maven/Java is somewhat inherently non-binary reproducible from reading https://maven.apache.org/guides/mini/guide-reproducible-builds.html 
(It looks to be an opt-in requirement)

I was also reading https://reproducible-builds.org/docs/jvm/
I can try to dig into JRuby and see.
