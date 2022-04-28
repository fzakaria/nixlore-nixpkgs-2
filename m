From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pleroma: `pleroma_ctl instance gen` fails due to missing COOKIE file
Date: Thu, 28 Apr 2022 19:19:31 +0000
Message-ID: <170805.c1112571054@nixpkgs.nixlore.dev>
In-Reply-To: <170805@nixpkgs.nixlore.dev>
References: <170805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170805#issuecomment-1112571054
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Obviously the easiest solution for this is to simply generate a cookie by default for interactive use on first run, but I'm unsure if this behavior would be undesireable for anyone's real-world use-case.

Instinctively I want to say it would be fine, though.
