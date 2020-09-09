From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thermald: 2.2 -> 2.3
Date: Wed, 09 Sep 2020 21:22:43 +0000
Message-ID: <97469.c689829185@nixpkgs.nixlore.dev>
In-Reply-To: <97469@nixpkgs.nixlore.dev>
References: <97469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97469#issuecomment-689829185
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the changelog version 2.3 requires Linux 5.8 or later, so we shouldn't merge it yet IMHO as we use 5.4 as default. Alternatively we could expose this as `thermald_2_3` in our package set.
