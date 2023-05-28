From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_accountsservice:_22.08.8_=E2=86=92_23.13.9?=
Date: Sun, 28 May 2023 10:21:17 +0000
Message-ID: <234592.c1566069956@nixpkgs.nixlore.dev>
In-Reply-To: <234592@nixpkgs.nixlore.dev>
References: <234592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234592#issuecomment-1566069956
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I imagine CVE-2012-6655 should only affects user that enabled `users.mutableUsers`

Edit: Yeah the only user of `user_change_password_authorized_cb` is `user_set_password`, which is disabled when `NIXOS_USERS_PURE` is set.
