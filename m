From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openmm
Date: Tue, 21 Feb 2023 13:29:58 +0000
Message-ID: <216577.c1438495181@nixpkgs.nixlore.dev>
In-Reply-To: <216577@nixpkgs.nixlore.dev>
References: <216577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216577#issuecomment-1438495181
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build failure with GCC 12 is certainly an `openmm` upstream bug which

I am not sure about this one. clang and g++ < 12 works flawless and a vectorisation pass of g++ calls this an compiler bug itself.
