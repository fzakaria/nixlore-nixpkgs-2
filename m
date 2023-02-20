From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr: 1.2.0.2583 -> 1.2.2.2699
Date: Mon, 20 Feb 2023 22:50:48 +0000
Message-ID: <217306.c1437644207@nixpkgs.nixlore.dev>
In-Reply-To: <217306@nixpkgs.nixlore.dev>
References: <217306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217306#issuecomment-1437644207
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The update script uses the releases api endpoint instead of the one for tags now. In my experience it doesn't expose pre-releases.

Bingo. Per [the docs](https://docs.github.com/en/rest/releases/releases?apiVersion=2022-11-28#get-the-latest-release), "the latest release is the most recent non-prerelease, non-draft release."
