From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Tue, 28 Sep 2021 22:58:32 +0000
Message-ID: <137069.c929683773@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#issuecomment-929683773
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It did happen on the other system as well, but only on the first try (I kept the output because it looked like a bug). Second attempt to do the same thing went through. The one where it's always failing is a CI Pipeline, so parts of the system get thrown away after each build.

Maybe I'll have to look up where that tensorflow-2.6.0-deps.tar.gz file comes from.
