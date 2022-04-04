From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: patch for CVE-2022-0905, CVE-2022-1058
Date: Mon, 04 Apr 2022 15:42:50 +0000
Message-ID: <167142.c1087717846@nixpkgs.nixlore.dev>
In-Reply-To: <167142@nixpkgs.nixlore.dev>
References: <167142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167142#issuecomment-1087717846
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had it on my radar, but nice that you took care of it @rnhmjoj!

@techknowlogick would you mind checking this as well? I recall you mentioned that applying these patches caused some additional issues.

Anyways, let's run the tests to see if there's something obvious.

@ofborg test gitea
