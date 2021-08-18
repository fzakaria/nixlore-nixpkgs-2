From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.websocket-client: 1.2.0 -> 1.2.1
Date: Wed, 18 Aug 2021 07:30:07 +0000
Message-ID: <134216.r732524457@nixpkgs.nixlore.dev>
In-Reply-To: <134216@nixpkgs.nixlore.dev>
References: <134216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134216#pullrequestreview-732524457
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`python-socks` is now an [optional](https://github.com/websocket-client/websocket-client/blob/master/ChangeLog) dependency.

To have proper support we should keep it as an input in `propagatedBuildInputs`.

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
