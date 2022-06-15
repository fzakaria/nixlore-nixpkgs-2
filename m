From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: wrap pipewire-pulse with pulseaudio
Date: Wed, 15 Jun 2022 08:18:37 +0000
Message-ID: <165125.r1007064993@nixpkgs.nixlore.dev>
In-Reply-To: <165125@nixpkgs.nixlore.dev>
References: <165125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165125#pullrequestreview-1007064993
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Wrappers should be avoided where possible, so adding pulseaudio to the systemd service PATH is the right thing to do.
