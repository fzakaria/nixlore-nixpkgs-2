From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchPypi -> fetchFromPyPI
Date: Sun, 16 Jan 2022 09:07:37 +0000
Message-ID: <146564.c1013837560@nixpkgs.nixlore.dev>
In-Reply-To: <146564@nixpkgs.nixlore.dev>
References: <146564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146564#issuecomment-1013837560
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have quite mixed feelings about this. By now, I don't really like fetchers that build upon other *actual* fetchers. So, in case of `fetchPypi`, I much rather have a function that returns the url that can then be passed to `fetchurl`. But I guess preferences differ. Without really having a documented way on what direction we want to go with fetchers I'd say either way could go.
