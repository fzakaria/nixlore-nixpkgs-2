From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12, gcc13: always mangle __FILE__ into invalid store path
Date: Wed, 04 Oct 2023 19:49:35 +0000
Message-ID: <255192.c1747536770@nixpkgs.nixlore.dev>
In-Reply-To: <255192@nixpkgs.nixlore.dev>
References: <255192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255192#issuecomment-1747536770
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi Have you tried to submit this patch upstream? I am recalling how I never got around to that with the Binutils patch, and then it became hard to maintain and that patch was puled out (by you no less :P).

I sorely miss that patch (now, because LLVM depends on libbfd for the LTO plugin, I always end up recompiling LLVM for new arches even though it is multitarget). I don't want you to lose this patch and miss it too. So I think the lesson is to submit upstream first.

To be clear I am definitely *not* saying we should block doing this on them accepting the patch. Rather that there should at least be an email thread we can link in Nixpkgs, and have the upstreaming process be started. Perfectly fine if it a takes a while for it to resolve itself.
