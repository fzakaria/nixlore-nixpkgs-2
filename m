From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-plugins.matrix-synapse-mjolnir-antispam: 1.4.1 -> 1.4.2
Date: Mon, 16 May 2022 08:38:38 +0000
Message-ID: <171915.r973594952@nixpkgs.nixlore.dev>
In-Reply-To: <171915@nixpkgs.nixlore.dev>
References: <171915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171915#pullrequestreview-973594952
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. The only change in the python module is that it now uses the same version in `setup.py` als mjolnir (before it was just `0.1.0`).

https://github.com/matrix-org/mjolnir/commit/3d10f998b747b63e85b739bd0d84cc8e8926309f
https://github.com/matrix-org/mjolnir/commit/a88fc64a0799de9c237aa3974daac8a8992388b8

Reviewed-by: jojosch <jojosch@users.noreply.github.com>
