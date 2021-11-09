From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shogun fails to build on master
Date: Tue, 09 Nov 2021 01:12:34 +0000
Message-ID: <142811.c963721585@nixpkgs.nixlore.dev>
In-Reply-To: <142811@nixpkgs.nixlore.dev>
References: <142811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142811#issuecomment-963721585
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to sit and take a look at the error, and I actually fixed it. I don't really use Eigen but the patch makes sense.

So, I can send a PR to keep this package on the repo for another cycle at least. I mean, I already did all of the work and it builds. Other distros end up removing it because nobody cares to maintain it.
