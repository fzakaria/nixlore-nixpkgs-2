From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde/gear: 21.12.2 -> 21.12.3
Date: Sat, 12 Mar 2022 23:18:15 +0000
Message-ID: <163079.c1065982637@nixpkgs.nixlore.dev>
In-Reply-To: <163079@nixpkgs.nixlore.dev>
References: <163079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163079#issuecomment-1065982637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should go to master with the framework 5.91 update. You can throw things onto staging-next when some update is required for it. Same is done with rust from time to time. Or someone is checking this PR every other day if staging-next is already merged.

Also the delay is caused by Darwin which is totally unrelated to this and also does not trigger a rebuild of rust.
