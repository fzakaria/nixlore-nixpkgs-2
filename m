From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: unvendor curl dependency
Date: Thu, 26 Aug 2021 00:47:47 +0000
Message-ID: <135030.c905973455@nixpkgs.nixlore.dev>
In-Reply-To: <135030@nixpkgs.nixlore.dev>
References: <135030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135030#issuecomment-905973455
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Thanks for the very thorough investigation. I haven't considered adding the SystemConfiguration because I didn't realize that it was an option since cargo-c is not a part of bootstrap. For nixpkgs-fmt, I think some people want to run that before next branch off, I'd rather let them work on that.
