From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/workflows/labels.yml: label PRs
Date: Sat, 20 Feb 2021 01:21:32 +0000
Message-ID: <113077.c782508195@nixpkgs.nixlore.dev>
In-Reply-To: <113077@nixpkgs.nixlore.dev>
References: <113077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113077#issuecomment-782508195
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to mention that this will need to be backported and future changes to the list of labels would also need to be backported if we want the labels kept in sync for the release branch. I don't think that would be too much hassle?

We could add an action for keeping `.github/**` synced to the release branch, might be useful for other things in that directory like the PR templates? Simplest option would probably be just checking the diff between the branches and posting a comment.
