From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] jdk: point attributes without version suffix to latest
Date: Wed, 29 Jul 2020 02:34:40 +0000
Message-ID: <89731.c665395479@nixpkgs.nixlore.dev>
In-Reply-To: <89731@nixpkgs.nixlore.dev>
References: <89731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89731#issuecomment-665395479
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it'd be great to have `jdk` etc. point to 14 (and then 15 etc.); and introduce a `jdk_lts` that points to 11 (and then 17 (?) etc.).

I also agree that this is the right approach, to just do the rename and make sure it doesn't cause any rebuilds.  Then we can gradually replace all the resulting `jdk8`s with `jdk` or `jdk_lts` as appropriate for the package.

Sadly I don't have much time right now to help with this effort, but if that changes I'll jump in as I can.
