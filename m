From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flannel: 0.13.0 -> 0.15.1
Date: Sat, 11 Dec 2021 11:04:15 +0000
Message-ID: <149437.c991600887@nixpkgs.nixlore.dev>
In-Reply-To: <149437@nixpkgs.nixlore.dev>
References: <149437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149437#issuecomment-991600887
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can someone running kubernetes test whether there are any issues, it seems k8s tests time out.

The RBAC tests hang using both `master` and this PR on my machine. Will try to investigate.
