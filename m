From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pin actions to a full length commit SHA
Date: Sun, 03 Oct 2021 18:50:34 +0000
Message-ID: <140301.c933005406@nixpkgs.nixlore.dev>
In-Reply-To: <140301@nixpkgs.nixlore.dev>
References: <140301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140301#issuecomment-933005406
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that the github actions should probably not be pinned.

I like pinning the other actions just to protect from malicious updates. I agree that that protection is mostly limited to somebody pointing out an update is malicious before we update if we don't review the diff. Reviewing the diff may still be easier than doing a full review. Although most of the actions here seem to be fairly small in scope so maybe a review isn't that hard.

Also https://github.com/actions/github-script may be an option to replace the actions that just comment or do other super basic stuff.

In general I don't like using many actions from different repos in my own projects but it's also hard to have nice CI and mostly trusted actions.
