From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt: does not explicitly require gvfs package
Date: Sun, 23 May 2021 15:54:06 +0000
Message-ID: <121031.r666282124@nixpkgs.nixlore.dev>
In-Reply-To: <121031@nixpkgs.nixlore.dev>
References: <121031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121031#pullrequestreview-666282124
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks reasonable.

- It does not actually seem to use its own reconfigured gvfs so there is no need to override the default package.
- `preRequisitePackages` just get added to `environment.systemPackages`, which the gvfs module does as well.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
