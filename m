From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mikutter: 4.0.0 -> 4.1.4
Date: Thu, 15 Apr 2021 17:59:12 +0000
Message-ID: <119454.c820623153@nixpkgs.nixlore.dev>
In-Reply-To: <119454@nixpkgs.nixlore.dev>
References: <119454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119454#issuecomment-820623153
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to addressing review comments, I've made the following additional changes:

- Fixed Darwin build
- Added an `.app` bundle for Darwin
- Added an `installCheck` test

The test probably wouldn't catch errors originating from the most fragile dependencies, namely ruby-gnome gems, but it's better than nothing.
