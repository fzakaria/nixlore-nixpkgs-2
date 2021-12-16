From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: fix listenAddress configuration flags
Date: Thu, 16 Dec 2021 07:41:42 +0000
Message-ID: <150743.r833734206@nixpkgs.nixlore.dev>
In-Reply-To: <150743@nixpkgs.nixlore.dev>
References: <150743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150743#pullrequestreview-833734206
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I verified that this check is correct by inspecting the source. The option was named `bind_to_address` since its introduction, so this just corrects an error I made while writing the module.

Reviewed-by: tobim <tobim@users.noreply.github.com>
