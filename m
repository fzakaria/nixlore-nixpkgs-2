From: "res0nat0r" <res0nat0r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison: M4i -> M5b
Date: Wed, 26 Jul 2023 18:57:54 +0000
Message-ID: <244225.c1652333025@nixpkgs.nixlore.dev>
In-Reply-To: <244225@nixpkgs.nixlore.dev>
References: <244225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244225#issuecomment-1652333025
X-GitHub-Login: res0nat0r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have #244253 out there and I will close it now, but a question I have is, is there a reason why we changing the release names from upstream?

`version = "1.0.${finalAttrs.milestone_id}-alpha";`

Upstream releases are named `M5b`, `M5a`, `M4i`, etc. Where as we're naming them such as `1.0M5b-alpha`.

https://github.com/unisonweb/unison/releases
