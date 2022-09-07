From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `aws-sdk-cpp` build failure on x86_64-linux as of `092d8e3d`
Date: Wed, 07 Sep 2022 19:13:16 +0000
Message-ID: <190081.c1239776455@nixpkgs.nixlore.dev>
In-Reply-To: <190081@nixpkgs.nixlore.dev>
References: <190081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190081#issuecomment-1239776455
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a weird error... The build looks like it was killed but it didn't time out. Perhaps an OOM kill?

I'll close for now since this doesn't appear to be an issue with the derivation.
