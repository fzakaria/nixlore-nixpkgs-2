From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Tue, 11 Apr 2023 14:08:56 +0000
Message-ID: <218143.c1503431594@nixpkgs.nixlore.dev>
In-Reply-To: <218143@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1503431594
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `webkit2-sharp`, I filed [hbons/webkit2-sharp#6](//github.com/hbons/webkit2-sharp/issues/6).

For now replacing [`parentInstance` here](https://github.com/hbons/webkit2-sharp/blob/a59fd76dd730432c76b12ee6347ea66567107ab9/sources/webkit2-sharp-api.raw#L3618) to `parent` seems to work. Though that sounds like a generated file and I am not sure if this is actually a breaking change for 4.0.

Edit: 029a32f463f95b89b59ae6e259cb8e4c9d24e8ee
