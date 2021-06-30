From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add -D flag to prevent forking into a separate process
Date: Wed, 30 Jun 2021 11:05:40 +0000
Message-ID: <122844.r695991140@nixpkgs.nixlore.dev>
In-Reply-To: <122844@nixpkgs.nixlore.dev>
References: <122844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122844#pullrequestreview-695991140
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This change makes sense and we see another project using it. The only unfortunate part is that we don't explicitly understand why `Type = "forking";` doesn't work... 🤔 Anyone care to dig into that for a few minutes to solve the mystery? Regardless, if this has been tested well enough I think we're good to merge.

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
