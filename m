From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix replaceStdenv evaluation: avoid infinite recursion
Date: Wed, 30 Aug 2023 12:18:33 +0000
Message-ID: <144747.c1699057648@nixpkgs.nixlore.dev>
In-Reply-To: <144747@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747#issuecomment-1699057648
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dguibert where do we stand progress-wise? Any interest or bandwidth to continue pursuing this?

My main concern was that it used to work (for quite some years) and a patch broke that. I also understand that my override might not have use the right fetchurl.
Thanks to @trofi, I've applied his suggestions. 
Unfortunately I didn't spend enough time nor have enough bandwidth to provide a cleaner solution.
