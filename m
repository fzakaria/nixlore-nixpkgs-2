From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: fix aarch64 test
Date: Thu, 30 Dec 2021 00:53:40 +0000
Message-ID: <152422.c1002828945@nixpkgs.nixlore.dev>
In-Reply-To: <152422@nixpkgs.nixlore.dev>
References: <152422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152422#issuecomment-1002828945
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have a link to a failing test or some more explanation of why audit is needed in PATH? I don't see anything calling audit directly in there.. Even moreso if that is only required for aarch64.
