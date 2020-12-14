From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-manual: start gradual conversion to markdown
Date: Mon, 14 Dec 2020 15:16:31 +0000
Message-ID: <106847.c744508655@nixpkgs.nixlore.dev>
In-Reply-To: <106847@nixpkgs.nixlore.dev>
References: <106847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106847#issuecomment-744508655
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that Markdown is supposed to be a light-weight, trivial format, it would be quite sad if it required adding gigabytes and hours of build-time dependencies...

Well, the issue is that that supposition is at odds with requirements for complex technical documentation documents. That is why CommonMark/Markdown is almost never used as is and most implementations extend it. Even https://github.com/NixOS/rfcs/pull/72, vague as it is on other implementation details, acknowledges the necessity of extensions.
