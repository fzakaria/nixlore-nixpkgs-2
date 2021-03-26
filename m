From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Darwin platform versions
Date: Fri, 26 Mar 2021 06:13:16 +0000
Message-ID: <111988.c807965694@nixpkgs.nixlore.dev>
In-Reply-To: <111988@nixpkgs.nixlore.dev>
References: <111988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111988#issuecomment-807965694
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefloweringash This does not evaluate btw.

I didn't know a nice way to have the `darwinPlatform` be absent on platforms other than darwin. I had it as a `throw` which was triggering on linux platforms. I've made it a `null`, which doesn't quite seem correct but should at least not break unless it's actually used, and not silently fail if interpolated.
