From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_appstream:_0.14.4_=E2=86=92_0.15.2?=
Date: Fri, 25 Feb 2022 16:26:16 +0000
Message-ID: <161837.c1051000843@nixpkgs.nixlore.dev>
In-Reply-To: <161837@nixpkgs.nixlore.dev>
References: <161837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161837#issuecomment-1051000843
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With eye ball some more similar failure will happen e.g. https://github.com/ximion/appstream/blob/v0.15.2/qt/pool.h#L73
Maybe revert https://github.com/ximion/appstream/commit/41426d7bed38c93d146eacf4643c25c676675bc3 (and additionally patch qt/component.h) should work.
