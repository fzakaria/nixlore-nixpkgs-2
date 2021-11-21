From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: use the count backend for quota plugin
Date: Sun, 21 Nov 2021 18:23:13 +0000
Message-ID: <141833.r811950925@nixpkgs.nixlore.dev>
In-Reply-To: <141833@nixpkgs.nixlore.dev>
References: <141833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141833#pullrequestreview-811950925
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works as expected.
`doveadm mailbox status -u user@domain vsize '*'` takes less than a second.

Reviewed-by: symphorien <symphorien@users.noreply.github.com>
