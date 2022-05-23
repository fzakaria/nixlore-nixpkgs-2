From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: null package
Date: Mon, 23 May 2022 05:02:42 +0000
Message-ID: <174032.c1134183070@nixpkgs.nixlore.dev>
In-Reply-To: <174032@nixpkgs.nixlore.dev>
References: <174032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174032#issuecomment-1134183070
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of packages use `= null` for bootstrapping. What if some package picks this up instead of the literal `null`?
