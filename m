From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtimelog: fix and update to latest master
Date: Tue, 27 Dec 2022 13:39:17 +0000
Message-ID: <197545.c1365908950@nixpkgs.nixlore.dev>
In-Reply-To: <197545@nixpkgs.nixlore.dev>
References: <197545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197545#issuecomment-1365908950
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah darn.  Now I see that ofborg has pointed out an evaluation failure :/  The new expression tries to use `pythonPackages` but it is not defined...
