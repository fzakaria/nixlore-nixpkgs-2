From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Wed, 04 May 2022 04:00:13 +0000
Message-ID: <147986.c1116904214@nixpkgs.nixlore.dev>
In-Reply-To: <147986@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#issuecomment-1116904214
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I know why it suddenly did that (show thousands of rebuilds), because gcc11 is a difference from how it was before for some platforms. Now master should be fine again :). Sorry for the churn.
