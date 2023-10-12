From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-init.service: error while merging configuration due to api key reset
Date: Thu, 12 Oct 2023 21:46:52 +0000
Message-ID: <260262.c1760407163@nixpkgs.nixlore.dev>
In-Reply-To: <260262@nixpkgs.nixlore.dev>
References: <260262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260262#issuecomment-1760407163
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@3JlOy-PYCCKUi I managed to create dummy syncthing device IDs and I am using them now in my PR #260306. I saw your PR https://github.com/NixOS/nixpkgs/pull/260556, and I think we can concentrate our efforts together on my PR at #260306, where I'm currently failing to reproduce your issue, your comments will be appreciated.

I am testing your issue without the 2nd commit in my PR (that is identical to your commit at #260556), and I'm testing that #259256 is fixed by reverting commit 82b59a8fb2331 just for testing (this works :)).
