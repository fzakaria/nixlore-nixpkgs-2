From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update and fix Linphone
Date: Thu, 28 Apr 2022 08:26:48 +0000
Message-ID: <157178.c1111895474@nixpkgs.nixlore.dev>
In-Reply-To: <157178@nixpkgs.nixlore.dev>
References: <157178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157178#issuecomment-1111895474
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lorenz It builds and works fine! (functionality tested: basic&encrypted chat, encrypted audio&video call)

I don't know what you mean by "cleanup [...] related to naming", but I see you decided to use `-DENABLE_STRICT=NO` to disable warnings turning to errors instead of disabling warnings individually. I'm curious, what's the reasoning behind this, ease of maintenance? What are the pros and cons? (This a non-blocker, I don't have an opinion on the topic.)

Also, have you seen my dependency cleanup commit? https://github.com/ThibaultLemaire/nixpkgs/commit/3dccfe356c86834ea02d4fbc50df8d4b52f2a476
As mentioned in the message I could have missed some things, but to the extent I have tested, everything works the same.

Additionally, I saw release notes mentioned somewhere in the contribution guidelines, should we update those as part of this PR?
