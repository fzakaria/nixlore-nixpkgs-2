From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferretdb: 0.9.2 -> 0.9.3
Date: Tue, 14 Mar 2023 09:28:05 +0000
Message-ID: <220997.c1467724379@nixpkgs.nixlore.dev>
In-Reply-To: <220997@nixpkgs.nixlore.dev>
References: <220997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220997#issuecomment-1467724379
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is not finding the compiled binary, however even if it would find the binary it would still fail because it will be missing its corresponding git revision information.
Should we just skip/delete this particular test?
