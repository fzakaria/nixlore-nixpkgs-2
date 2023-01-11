From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Wed, 11 Jan 2023 08:03:11 +0000
Message-ID: <208379.c1378367800@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1378367800
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question:is `manifest.toml` a lockfile?

I'm not sure what you mean by lock file in this context. The `Manifest.toml` file holds the entire dependency graph of a Julia project. It is generated and maintained by the Julia package manager `Pkg` and fixes the versions of all packages in a project.
