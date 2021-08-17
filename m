From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 78.13.0 -> 91.0 and use firefox expression
Date: Tue, 17 Aug 2021 19:00:06 +0000
Message-ID: <130116.c900554531@nixpkgs.nixlore.dev>
In-Reply-To: <130116@nixpkgs.nixlore.dev>
References: <130116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130116#issuecomment-900554531
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthewCroughan this should be fixed if you override the `mozilla` input of that firefox nightly flake with a new version:
https://github.com/mozilla/nixpkgs-mozilla/commit/0510159186dd2ef46e5464484fbdf119393afa58
