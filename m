From: "michielboekhoff" <michielboekhoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk18: init at 18+37
Date: Wed, 04 May 2022 09:01:12 +0000
Message-ID: <165354.c1117079806@nixpkgs.nixlore.dev>
In-Reply-To: <165354@nixpkgs.nixlore.dev>
References: <165354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165354#issuecomment-1117079806
X-GitHub-Login: michielboekhoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been test driving this for a few weeks. It's worked great until the recent glibc upgrade to 2.34 because this is still being built with glibc 2.33 (I've confirmed rebasing fixes this).

Can we get this off the ground please? Is there anything else to do to get this into `master`?
