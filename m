From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/containers: allow containers with long names to create private networks
Date: Thu, 25 Feb 2021 12:31:02 +0000
Message-ID: <100433.c785861520@nixpkgs.nixlore.dev>
In-Reply-To: <100433@nixpkgs.nixlore.dev>
References: <100433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100433#issuecomment-785861520
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that even on latest `master`, `linuxPackages.kernel` points to 5.4.x, which is < 5.8+.
