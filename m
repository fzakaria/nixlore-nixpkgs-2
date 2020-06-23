From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CherryPy fails to build
Date: Tue, 23 Jun 2020 00:17:56 +0000
Message-ID: <91220.c647832855@nixpkgs.nixlore.dev>
In-Reply-To: <91220@nixpkgs.nixlore.dev>
References: <91220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91220#issuecomment-647832855
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main issue is that the "http" base library no longer allows control characters in the url. I just disabled the tests in my PR, but upstream should probably change/remove the tests to react to the base libraries changing behavior.
