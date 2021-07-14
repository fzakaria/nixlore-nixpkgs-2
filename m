From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orocos-kdl: 1.5.0 propagation fix
Date: Wed, 14 Jul 2021 01:25:28 +0000
Message-ID: <130147.c879510569@nixpkgs.nixlore.dev>
In-Reply-To: <130147@nixpkgs.nixlore.dev>
References: <130147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130147#issuecomment-879510569
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds Eigen to the runtime closure, which ideally should never happen since Eigen is header only. I guess this might be okay for now because fixing this issue would require some significant patches to allow split outputs.
