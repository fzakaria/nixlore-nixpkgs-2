From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix markdown-preview-nvim
Date: Wed, 01 Jun 2022 10:24:03 +0000
Message-ID: <175708.r991738126@nixpkgs.nixlore.dev>
In-Reply-To: <175708@nixpkgs.nixlore.dev>
References: <175708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175708#pullrequestreview-991738126
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, but this will break again if upstream's dependencies change cause the vim plugin update script doesn't keep it at a certain version.

Reviewed-by: dotlambda <dotlambda@users.noreply.github.com>
