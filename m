From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME: Removing extraDomain from certificate does not work
Date: Fri, 26 Nov 2021 22:36:01 +0000
Message-ID: <147540.c980456901@nixpkgs.nixlore.dev>
In-Reply-To: <147540@nixpkgs.nixlore.dev>
References: <147540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147540#issuecomment-980456901
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

^ See my comment in the [upstream ticket](https://github.com/go-acme/lego/issues/1532#issuecomment-980456159) - I feel this would be better fixed in lego itself since surely it is unexpected behaviour. Coincidentally that ticket was opened just 3 days ago 😅 

This would work much better than us hacking in a solution (as we already do), and means we can remove `domainHash` from the module entirely without causing any unwanted force-renewals.
