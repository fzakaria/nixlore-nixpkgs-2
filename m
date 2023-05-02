From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: 3.0.8 -> 3.1.0
Date: Tue, 02 May 2023 12:39:45 +0000
Message-ID: <221206.c1531407298@nixpkgs.nixlore.dev>
In-Reply-To: <221206@nixpkgs.nixlore.dev>
References: <221206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221206#issuecomment-1531407298
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I intend to keep OpenSSL on LTS releases, because even updating it to those is more than enough effort (see e.g. #150093 and #210452).

If anyone sees real value in being on 3.1 (or any other non-LTS release) instead of 3.0 (or a future LTS release) and is willing to put in the work for this to actually work in nixpkgs… well, they can go ahead and do that, but tbh I'll probably stop trying to work on OpenSSL in nixpkgs, because those efforts will probably just end up like what lead to #215109.
