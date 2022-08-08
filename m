From: "phfroidmont" <phfroidmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Mon, 08 Aug 2022 12:32:06 +0000
Message-ID: <185039.c1208067761@nixpkgs.nixlore.dev>
In-Reply-To: <185039@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#issuecomment-1208067761
X-GitHub-Login: phfroidmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests were failing from time to time when using Raft. I couldn't find a solution so I simply used etcd instead. Now it seems reliable and quite a bit faster.
@pennae Thanks a lot for all the feedback so far, it's very helpful.
