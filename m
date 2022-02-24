From: "asjur" <asjur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitkraken: 8.2.1 > 8.3.0
Date: Thu, 24 Feb 2022 08:55:20 +0000
Message-ID: <161419.c1049628484@nixpkgs.nixlore.dev>
In-Reply-To: <161419@nixpkgs.nixlore.dev>
References: <161419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161419#issuecomment-1049628484
X-GitHub-Login: asjur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we keep libs under libs in both args and `libPath` for readability?

You mean the order in which dependencies are specified? It doesn't seem like whoever updated this in the past cared about that since they are all over the place, my commit just adds it at the end to indicate it is the latest required dependency. Or am I misunderstanding?
