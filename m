From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junit: remove (broken since 2015)
Date: Mon, 02 Nov 2020 10:32:23 +0000
Message-ID: <102423.r521508159@nixpkgs.nixlore.dev>
In-Reply-To: <102423@nixpkgs.nixlore.dev>
References: <102423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102423#pullrequestreview-521508159
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree typically you'd get junit via the build tool (maven/gradle/sbt/...).

While I guess I can see how in theory you could have a scenario where it'd be useful to have it in the distro, that seems pretty obscure. I wouldn't be opposed to introducing a fixed version of the derivation at some point (along with a strong use case), but I'm in favor of deleting the broken package now.

Reviewed-by: raboof <raboof@users.noreply.github.com>
