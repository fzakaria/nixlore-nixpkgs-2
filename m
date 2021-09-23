From: "jnsaff" <jnsaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing_bcachefs: 5.13-2021-07-08 -> 5.13.2021-09-22
Date: Thu, 23 Sep 2021 14:08:25 +0000
Message-ID: <138986.c925850754@nixpkgs.nixlore.dev>
In-Reply-To: <138986@nixpkgs.nixlore.dev>
References: <138986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138986#issuecomment-925850754
X-GitHub-Login: jnsaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why did you revert the bcachefs-tools update? shouldn't it be in sync?
Two reasons really.
1. I thought they are expected as separate PR's in general, no?
2. bcachefs-tools build fails and I'd need to investigate how to fix that. 

> in any case, please squash the commits

I will do that.
