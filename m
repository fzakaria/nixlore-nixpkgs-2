From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fix build
Date: Fri, 15 Jan 2021 20:20:33 +0000
Message-ID: <109420.c761177435@nixpkgs.nixlore.dev>
In-Reply-To: <109420@nixpkgs.nixlore.dev>
References: <109420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109420#issuecomment-761177435
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks `dockerTools.tarsum`

I don't think so, I can build dockerTools.tarsum on master (and it's exactly what this is supposed to fix).
Did you cherry-pick this on top of nixos-unstable or something? Because this needs https://github.com/NixOS/nixpkgs/pull/108960 (which was already on master when this was merged).
