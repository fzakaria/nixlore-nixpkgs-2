From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 0.30.2 -> 0.31.0
Date: Tue, 07 Jun 2022 09:21:06 +0000
Message-ID: <176660.c1148417099@nixpkgs.nixlore.dev>
In-Reply-To: <176660@nixpkgs.nixlore.dev>
References: <176660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176660#issuecomment-1148417099
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff and ofborg LGTM.
> 
> Special update because of [fluxcd/helm-controller#479](https://github.com/fluxcd/helm-controller/issues/479) (Fix an issue where the token used for Helm operations would go stale if it was provided using a Bound Service Account Token Volume).

Looks a good reason to backport them.
