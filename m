From: "rbreslow" <rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: remove warning printed on systems without procfs
Date: Tue, 25 Jan 2022 17:21:41 +0000
Message-ID: <155651.c1021427432@nixpkgs.nixlore.dev>
In-Reply-To: <155651@nixpkgs.nixlore.dev>
References: <155651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155651#issuecomment-1021427432
X-GitHub-Login: rbreslow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this has already been resolved in GnuPG 2.3.33: 

- https://dev.gnupg.org/rGbcd8f0239dfc36f99fbbb8ee309828ccee8974c0
- https://dev.gnupg.org/T5656

Is there anything stopping us from just bringing in this new version?
