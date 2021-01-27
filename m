From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog: propagate fmt
Date: Wed, 27 Jan 2021 11:17:12 +0000
Message-ID: <110730.r577230933@nixpkgs.nixlore.dev>
In-Reply-To: <110730@nixpkgs.nixlore.dev>
References: <110730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110730#pullrequestreview-577230933
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I verified that the problem is fixed by creating a custom package that lists spdlog but not fmt in its buildInputs.

Reviewed-by: tobim <tobim@users.noreply.github.com>
