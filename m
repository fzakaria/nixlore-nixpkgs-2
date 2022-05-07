From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox: about:crashes don't work
Date: Sat, 07 May 2022 02:12:43 +0000
Message-ID: <107889.c1120111583@nixpkgs.nixlore.dev>
In-Reply-To: <107889@nixpkgs.nixlore.dev>
References: <107889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107889#issuecomment-1120111583
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built with crash-reporting enabled and everything seems to be working perfectly. Is there any reason we can't turn this on. In my case the reports are not even sending without asking first.

If tracking is a concern may we can change the default from `false` to `!privacySupport`.
