From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: darwin: disable hanging test completion
Date: Sat, 09 Oct 2021 03:11:44 +0000
Message-ID: <140970.c939214040@nixpkgs.nixlore.dev>
In-Reply-To: <140970@nixpkgs.nixlore.dev>
References: <140970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140970#issuecomment-939214040
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I was able to build git on master. Is this flaky for you, or is it system-specific? Either way the change seems reasonable.

> Does the completion work in an interactive shell? If not this needs fixing, if it is just the test I think this should be fine.

Agreed, but if hunting down the underlying cause is too time consuming I'd be okay with merging this as an incremental improvement. Better to have a semi-functional git with broken completions than be unable to build it at all.
