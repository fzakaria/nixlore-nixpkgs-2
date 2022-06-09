From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nodejs-10_x: remove"
Date: Thu, 09 Jun 2022 01:19:20 +0000
Message-ID: <176967.c1150569983@nixpkgs.nixlore.dev>
In-Reply-To: <176967@nixpkgs.nixlore.dev>
References: <176967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176967#issuecomment-1150569983
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting… why would this break eval, if trying to evaluate `nodejs-10_x` was already `throw`ing, since it was marked as insecure :thinking:

IMO we should just `sed -i 's/nodejs-10_x/nodejs-12_x/g` for these files :shrug:
