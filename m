From: "rencire" <rencire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.hid-nintendo: init at 3.1
Date: Thu, 07 Jan 2021 07:04:37 +0000
Message-ID: <108348.c755929492@nixpkgs.nixlore.dev>
In-Reply-To: <108348@nixpkgs.nixlore.dev>
References: <108348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108348#issuecomment-755929492
X-GitHub-Login: rencire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 3 packages failed to build:
> > linuxPackages-libre.hid-nintendo linuxPackages_4_4.hid-nintendo linuxPackages_4_9.hid-nintendo
> 
> Can you please blacklist those kernels to produce less build failures?

thanks for feedback. I'm not sure how to do this in the code.  In some of the examples, I see we have an `if then else` statement guarding against certain versions.  Is this the approach to take?

Trying this, and it didn't seem to work?
