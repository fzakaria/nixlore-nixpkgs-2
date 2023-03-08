From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: natively support oidc.client_secret_path
Date: Wed, 08 Mar 2023 10:44:07 +0000
Message-ID: <217482.r1330384995@nixpkgs.nixlore.dev>
In-Reply-To: <217482@nixpkgs.nixlore.dev>
References: <217482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217482#pullrequestreview-1330384995
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this makes sense for now, I do not think we should never use systemd cred store, but at the moment I am not sure if we have sufficient benefits for the complexity. 

I think we should revisit that when there is more prior art available in the Nix community (there might be, but I am not aware).

Reviewed-by: kradalby <kradalby@users.noreply.github.com>
