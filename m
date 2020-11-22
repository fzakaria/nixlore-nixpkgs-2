From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 246.4 -> 246.6
Date: Sun, 22 Nov 2020 16:02:31 +0000
Message-ID: <97989.c731769536@nixpkgs.nixlore.dev>
In-Reply-To: <97989@nixpkgs.nixlore.dev>
References: <97989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97989#issuecomment-731769536
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to backport to 20.09? There's #99127 causing sshd to be unavailable, which I imagine can inconvenience a lot of people. Or is it be better to backport just systemd/systemd-stable@78262fe807?
