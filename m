From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow configuring root as the owner of acme certificate files
Date: Sat, 27 Nov 2021 01:35:47 +0000
Message-ID: <140709.c980482912@nixpkgs.nixlore.dev>
In-Reply-To: <140709@nixpkgs.nixlore.dev>
References: <140709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140709#issuecomment-980482912
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think we can add a `useRoot` option which is explicit in intention and prevents users setting whoever they want. It's really important that the same user is used across all parts of the acme module... and this is still going to take some testing to validate. I can't create a solid argument against this other than that it is a lot of complexity to maintain.
