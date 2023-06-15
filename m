From: "yakimant" <yakimant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android SDK Tools broken: Cannot locate latest build tools
Date: Thu, 15 Jun 2023 09:11:15 +0000
Message-ID: <237721.c1592670830@nixpkgs.nixlore.dev>
In-Reply-To: <237721@nixpkgs.nixlore.dev>
References: <237721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237721#issuecomment-1592670830
X-GitHub-Login: yakimant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mentioned this workaround in my initial message.

A bit of our case:
`apkanalyzer` from `tools` was used historicatlly (it can only run on JDK8).
So now we are switching Android SDK Tools to Android SDK Command-Line Tools (it can only run on JDK11, so we upgrade it too).

This issue was created to highlight the issue with `apkanalyzer` from `tools` in nixpkgs.
It is there, but you cannot run it. I propose either to remove `tools` or fix the issue for better clarity.
