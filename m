From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nss, nspr, nss_wrapper: cleanup, format
Date: Tue, 10 Aug 2021 12:49:42 +0000
Message-ID: <133360.c895999818@nixpkgs.nixlore.dev>
In-Reply-To: <133360@nixpkgs.nixlore.dev>
References: <133360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133360#issuecomment-895999818
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify: I think making many PRs like this (formatting single files) should also be discussed first. Your use case (automatically formatting when you make changes) is valid, but also it breaks `git blame` and merges of commits done before the formatting. You should consider that the drawbacks of formatting old expressions might outweigh the benefits.
