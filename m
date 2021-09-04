From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit_11_{3,4}: init at 11.{3,4}.1
Date: Sat, 04 Sep 2021 18:39:48 +0000
Message-ID: <136655.c913019869@nixpkgs.nixlore.dev>
In-Reply-To: <136655@nixpkgs.nixlore.dev>
References: <136655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136655#issuecomment-913019869
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I noticed that you reviewed as "request changes" regarding the `cudatoolkit_11` alias. I actually wasn't planning on updating the `cudatoolkit_11` alias in this PR since it may have cudnn/etc conflicts. What are people's preferences on updating everything in this PR vs updating in future PRs? I'm happy to do either one.

> I think there are a couple other places that need to be updated such as pkgs/test/cuda

Ah, good call. This may be a noob question but how do I run the tests in pkgs/test/cuda?
