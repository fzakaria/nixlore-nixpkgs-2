From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: 2.4.1 -> 2.4.3
Date: Thu, 24 Nov 2022 08:25:01 +0000
Message-ID: <202208.c1326107176@nixpkgs.nixlore.dev>
In-Reply-To: <202208@nixpkgs.nixlore.dev>
References: <202208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202208#issuecomment-1326107176
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered the `forceFetchGit` arg, which is actually what we want and shouldn't suffer from the same determinism issues. @risicle please give it another try.
