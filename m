From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/update-users-groups: read access to /etc/shadow for group shadow
Date: Thu, 18 Mar 2021 07:08:41 +0000
Message-ID: <116644.c801687158@nixpkgs.nixlore.dev>
In-Reply-To: <116644@nixpkgs.nixlore.dev>
References: <116644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116644#issuecomment-801687158
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

---

If you can find some reasoning on why `0440` is more desirable over `0640`, feel free to open a PR with that justification. But, at the moment, I think it's fine to leave it as `0640` (considering it's owned by `root:shadow`).
