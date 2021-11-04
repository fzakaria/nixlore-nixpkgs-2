From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Suppress deprecation warnings on darwin
Date: Thu, 04 Nov 2021 17:19:35 +0000
Message-ID: <144623.c961254852@nixpkgs.nixlore.dev>
In-Reply-To: <144623@nixpkgs.nixlore.dev>
References: <144623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144623#issuecomment-961254852
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.
This is a duplicate of #137512. My last [comment](https://github.com/NixOS/nixpkgs/pull/137512#issuecomment-927114300) links to two commits that fix this directly in kitty.

> These warnings are being shown to the wrong people anyway. It's always good for upstream developers to enable these and tackle them quickly. But for us packagers, they're irrelevant - we're just building and redistributing the package.

I disagree. If we get an error message, we should report it to upstream and have them fix it if possible. They can't test their software in every environment and might not know about the issue. IMO ignoring warnings should only be done as a temporary fix to get the package to compile quickly or if upstream isn't cooperating or responding. In this case the proper fix from upstream already exists.

@azuwis are you still interested in completing your PR? I think all the pieces to make it work are there. Just fetch the two commits as patches and conditionally pass UserNotifications as an input.
