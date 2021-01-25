From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spglib: init at 1.16.0
Date: Mon, 25 Jan 2021 16:45:03 +0000
Message-ID: <110753.c766949322@nixpkgs.nixlore.dev>
In-Reply-To: <110753@nixpkgs.nixlore.dev>
References: <110753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110753#issuecomment-766949322
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure how that would look like, as they live in different package subspaces in nixpkgs. Having different versions may not be an issue as it is unlikely that one project depends on both C-API and Python at the same time.
This solution now is at least of low complexity.
Do have a suggestion or do you know of a similar case?
