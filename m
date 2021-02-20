From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_14: set knownVulnerabilities
Date: Sat, 20 Feb 2021 21:05:21 +0000
Message-ID: <113054.c782749325@nixpkgs.nixlore.dev>
In-Reply-To: <113054@nixpkgs.nixlore.dev>
References: <113054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113054#issuecomment-782749325
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this really have been backported? 

`1.14` is unsupported, that doesn't change just because it's on a release branch.

> This breaks evaluation of a whole bunch of stuff ...

What's the alternative?

Either every dependant package needs fixed first or we never mark anything as vulnerable?
