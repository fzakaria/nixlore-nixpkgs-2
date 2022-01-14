From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_wireplumber:_0.4.6_=E2=86=92_0.4.7?=
Date: Fri, 14 Jan 2022 15:03:35 +0000
Message-ID: <154881.r853019424@nixpkgs.nixlore.dev>
In-Reply-To: <154881@nixpkgs.nixlore.dev>
References: <154881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154881#pullrequestreview-853019424
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Someone has reported the same problem I'm seeing and there is a fix pending upstream: https://gitlab.freedesktop.org/pipewire/wireplumber/-/merge_requests/294

With that patch applied the default sink setting is honoured again, and switching it works as it should.
