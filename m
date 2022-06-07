From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 0.30.2 -> 0.31.0
Date: Tue, 07 Jun 2022 07:26:23 +0000
Message-ID: <176660.r997630630@nixpkgs.nixlore.dev>
In-Reply-To: <176660@nixpkgs.nixlore.dev>
References: <176660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176660#pullrequestreview-997630630
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff and ofborg LGTM.

Special update because of https://github.com/fluxcd/helm-controller/issues/479 (Fix an issue where the token used for Helm operations would go stale if it was provided using a Bound Service Account Token Volume).

Reviewed-by: bryanasdev000 <bryanasdev000@users.noreply.github.com>
