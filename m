From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add missing removeAttrs builtin
Date: Thu, 20 Apr 2023 18:51:37 +0000
Message-ID: <227124.r1394582573@nixpkgs.nixlore.dev>
In-Reply-To: <227124@nixpkgs.nixlore.dev>
References: <227124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227124#pullrequestreview-1394582573
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We've considered the alternatives, and I think by adding a function with a new name we can solve the currying issue of the existing, established function. As mentioned, changing the meaning without changing the name would be rather confusing, so this PR is a net positive and does not lead to an unnecessarily local optimum.

Reviewed-by: roberth <roberth@users.noreply.github.com>
