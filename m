From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner 404
Date: Thu, 23 Feb 2023 11:06:36 +0000
Message-ID: <217721.c1441568459@nixpkgs.nixlore.dev>
In-Reply-To: <217721@nixpkgs.nixlore.dev>
References: <217721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217721#issuecomment-1441568459
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had the same problem, the fix for this is to use a fine-grained Personal Access Token instead of the runner token.

I have a PR that improves the documentation to make that clear: https://github.com/NixOS/nixpkgs/pull/217827
