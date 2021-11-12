From: "juselius" <juselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubelet: Disable cgroupsv2 for kubelet hosts (bug/workaround)
Date: Fri, 12 Nov 2021 20:59:06 +0000
Message-ID: <138125.c967544597@nixpkgs.nixlore.dev>
In-Reply-To: <138125@nixpkgs.nixlore.dev>
References: <138125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138125#issuecomment-967544597
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup @SuperSandro2000! The solution is simple: Just set `systemd.enableUnifiedCgroupHierarchy = false;` and all is well again.
