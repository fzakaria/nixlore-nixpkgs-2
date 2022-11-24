From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: 2.4.1 -> 2.4.3
Date: Thu, 24 Nov 2022 00:15:16 +0000
Message-ID: <202208.c1325792324@nixpkgs.nixlore.dev>
In-Reply-To: <202208@nixpkgs.nixlore.dev>
References: <202208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202208#issuecomment-1325792324
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps this is an artifact of `leaveDotGit` which is not often seen, since it's not used commonly? 

Ugh, yes see #8567. We'll probably need to find an alternative to `leaveDotGit`. This is only needed as a hack because airflow somehow has different content for the release github tarball vs the actual repo content at that tag (missing the tests).
