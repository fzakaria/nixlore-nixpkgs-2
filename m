From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Allow to (un)define _FORTIFY_SOURCE to make ASan works.
Date: Wed, 30 Nov 2022 01:10:20 +0000
Message-ID: <191192.c1331517091@nixpkgs.nixlore.dev>
In-Reply-To: <191192@nixpkgs.nixlore.dev>
References: <191192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191192#issuecomment-1331517091
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From quick test I did: it does allow to silent the warning but my PR allow to do this automatically. So it serve another goal. I think disabling automatically when asan is on is ok because they serve the same goal.
