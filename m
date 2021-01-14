From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 7.3.6 -> 7.3.7
Date: Thu, 14 Jan 2021 16:33:37 +0000
Message-ID: <109377.c760310912@nixpkgs.nixlore.dev>
In-Reply-To: <109377@nixpkgs.nixlore.dev>
References: <109377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109377#issuecomment-760310912
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We only backport a very small set of updates so I just wanted to ask if there is any particularly reason.

Probably a better way to word this is, "We don't backport breaking changes, unless there's security reasons".

Most updates don't get backported because backporting is additional work, and most active contributors just live on unstable.
