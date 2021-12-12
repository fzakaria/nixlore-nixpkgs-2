From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: disable rbac tests
Date: Sun, 12 Dec 2021 03:18:46 +0000
Message-ID: <150359.c991827784@nixpkgs.nixlore.dev>
In-Reply-To: <150359@nixpkgs.nixlore.dev>
References: <150359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150359#issuecomment-991827784
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe set `meta.timeout` to something small (couple minutes?) instead of disabling them outright? having them not even show up might mean they'll never be fixed

The kubernetes tests have been broken previously for months before someone fixed them so I don't see that setting a timeout is actually helpful here.
