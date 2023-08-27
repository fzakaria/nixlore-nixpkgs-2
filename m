From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-agent: 3.0.755.0 -> 3.2.1297.0
Date: Sun, 27 Aug 2023 09:58:21 +0000
Message-ID: <248716.c1694624185@nixpkgs.nixlore.dev>
In-Reply-To: <248716@nixpkgs.nixlore.dev>
References: <248716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248716#issuecomment-1694624185
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a few more tests on a heavily loaded machine and I was not able to reproduce the issue related to the test.

I'm going to merge this as is as it is still better than what we currently have. If we see the test is problematic on a regular basis we can either remove it or increase the `time.Sleep` values it uses.
