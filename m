From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.03] mutt: 1.14.6 -> 2.0.2
Date: Fri, 20 Nov 2020 23:04:02 +0000
Message-ID: <104423.c731451564@nixpkgs.nixlore.dev>
In-Reply-To: <104423@nixpkgs.nixlore.dev>
References: <104423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104423#issuecomment-731451564
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a good idea to backport 2.0: it has enough breaking changes that it has been added to the 21.03 release notes.
If possible, I'd look into patching it with just this bug fix instead.
