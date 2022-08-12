From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11-beta: mark broken for linux 5.19
Date: Fri, 12 Aug 2022 20:38:21 +0000
Message-ID: <186321.c1213495425@nixpkgs.nixlore.dev>
In-Reply-To: <186321@nixpkgs.nixlore.dev>
References: <186321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186321#issuecomment-1213495425
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure nvidia intends for stable releases to supersede beta releases if they are a newer version than the published beta. 

When they patched the stable `515.65` branch for linux 5.19 they also patched the old `510.85` branch, but not the beta branch.
