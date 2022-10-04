From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: don't taint on unmerged /usr
Date: Tue, 04 Oct 2022 09:49:27 +0000
Message-ID: <194331.r1129622046@nixpkgs.nixlore.dev>
In-Reply-To: <194331@nixpkgs.nixlore.dev>
References: <194331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194331#pullrequestreview-1129622046
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall LGTM. Can you add a test to not see `unmerged-usr` in a "Tainted:" line in `systemctl status` output to `nixosTests.systemd`?
