From: "cmoog" <cmoog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: fix package layout and script patches
Date: Sun, 21 Aug 2022 13:54:31 +0000
Message-ID: <186325.c1221551131@nixpkgs.nixlore.dev>
In-Reply-To: <186325@nixpkgs.nixlore.dev>
References: <186325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186325#issuecomment-1221551131
X-GitHub-Login: cmoog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veehaitch Like I mentioned [here](https://github.com/NixOS/nixpkgs/pull/186325#discussion_r950734646), all of those proposed changes would cause breakage due to their escape/quote handling. Making those proposed changes would break this PR.
