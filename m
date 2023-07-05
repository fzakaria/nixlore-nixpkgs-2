From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: don't recursively change file owners/permissions
Date: Wed, 05 Jul 2023 11:56:41 +0000
Message-ID: <228508.r1514344692@nixpkgs.nixlore.dev>
In-Reply-To: <228508@nixpkgs.nixlore.dev>
References: <228508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228508#pullrequestreview-1514344692
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

It's perfectly sufficient to ensure that the structure exists as desired and if the permissions inside get messed up, that's most likely because of human error, so manual fixing will be most likely necessary anyways in that case.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
