From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 3.1c -> 3.2
Date: Sat, 17 Apr 2021 08:09:37 +0000
Message-ID: <119322.c821786778@nixpkgs.nixlore.dev>
In-Reply-To: <119322@nixpkgs.nixlore.dev>
References: <119322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119322#issuecomment-821786778
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

beware the no-error client/server incompatibility, need to restart all tmux servers after upgrading. https://github.com/tmux/tmux/issues/2659, https://github.com/tmux/tmux/issues/2653
