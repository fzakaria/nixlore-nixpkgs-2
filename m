From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] D compiler update
Date: Tue, 14 Sep 2021 07:55:00 +0000
Message-ID: <135905.c918905032@nixpkgs.nixlore.dev>
In-Reply-To: <135905@nixpkgs.nixlore.dev>
References: <135905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135905#issuecomment-918905032
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to reply by Email but it hasn't appeared, so reposting normally.

On 13.9.2021 18.51, Petar Kirov wrote:
> Perhaps we should mark darwin as a bad platform then?
>
> Or perhaps we should mark the package as conditionally as broken?

Better just disable the test I think. The bug is classified only major in D bugzilla, not a blocker. There are probably dozens of issues of this caliber that have surfaced from a system update, this one just happened to hit a test.
