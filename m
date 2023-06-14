From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopus: fix build on aarch64-linux
Date: Wed, 14 Jun 2023 11:17:34 +0000
Message-ID: <237208.c1590996749@nixpkgs.nixlore.dev>
In-Reply-To: <237208@nixpkgs.nixlore.dev>
References: <237208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237208#issuecomment-1590996749
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was not installing its pkg-config file correctly. It should be fixed after https://github.com/NixOS/nixpkgs/pull/237243
