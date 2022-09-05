From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add `definitionsWithLocations` to evaluated options
Date: Mon, 05 Sep 2022 11:56:42 +0000
Message-ID: <189836.c1236905588@nixpkgs.nixlore.dev>
In-Reply-To: <189836@nixpkgs.nixlore.dev>
References: <189836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189836#issuecomment-1236905588
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.03% of all allocations is a surprisingly low overhead for an extra attribute and thunk on every option.
Positively I wonder if we should even deprecate `files` then, but more critically I wonder if the performance report is representative.

@infinisil wdyt?
