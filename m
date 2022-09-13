From: "Weathercold" <Weathercold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Small optimization
Date: Tue, 13 Sep 2022 19:46:37 +0000
Message-ID: <121875.c1245881319@nixpkgs.nixlore.dev>
In-Reply-To: <121875@nixpkgs.nixlore.dev>
References: <121875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121875#issuecomment-1245881319
X-GitHub-Login: Weathercold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests are also passing. I was a little confused because this would cause an error with `{ foo ? bar }: {}` in a module, but apparently that's also the case on 20.09, so it seems to be expected behavior.

@Ma27 Hello after one year, may I ask why is this error expected behavior? I'm trying to add optional arguments to my module and I don't see how allowing them would be a problem.
