From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-coredump: fix group id
Date: Wed, 22 Feb 2023 13:15:45 +0000
Message-ID: <215345.c1439999849@nixpkgs.nixlore.dev>
In-Reply-To: <215345@nixpkgs.nixlore.dev>
References: <215345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215345#issuecomment-1439999849
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I think we should deprecate the practice of assigning static gid/uid to these systemd users altogether. As these ids are already inconsistent across distributions, and I think no one would rely on them to be of some specific value (across machines or something).
