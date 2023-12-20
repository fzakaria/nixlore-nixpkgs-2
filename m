From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't use python3Minimal where it is not required
Date: Wed, 20 Dec 2023 14:48:41 +0000
Message-ID: <254773.r1791044684@nixpkgs.nixlore.dev>
In-Reply-To: <254773@nixpkgs.nixlore.dev>
References: <254773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254773#pullrequestreview-1791044684
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I follow the rationale for this change. How is python3Minimal a cache miss when the usage you remove are in places that are built by hydra?
