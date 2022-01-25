From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 2.6.0 -> 3.0.1
Date: Tue, 25 Jan 2022 03:36:06 +0000
Message-ID: <156466.r861750638@nixpkgs.nixlore.dev>
In-Reply-To: <156466@nixpkgs.nixlore.dev>
References: <156466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156466#pullrequestreview-861750638
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like a flaky test upstream, which is why the first build failed for me. A re-run fixed it. I'm not sure if/how to mark a package as "possibly has flaky test" but that seems like a useful signal for packages that depend on a test-suite that could have flaky tests.

^ Possibly out of scope for this PR? LGTM otherwise 🙂

Reviewed-by: ghost <ghost@users.noreply.github.com>
