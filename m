From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.05] onionshare: 2.3.1 -> 2.4
Date: Tue, 05 Oct 2021 23:03:40 +0000
Message-ID: <140661.c935002583@nixpkgs.nixlore.dev>
In-Reply-To: <140661@nixpkgs.nixlore.dev>
References: <140661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140661#issuecomment-935002583
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I can get it to use stem 1.8.1 if I make sure it's using `overridePythonAttrs` instead of `overrideAttrs`. Not sure how it's working in master. But that still doesn't fix it. Which is strange.

Anyway, feels like a "tomorrow" problem. Will push the macos test fix though.
