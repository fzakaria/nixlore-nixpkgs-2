From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxkit: Fix building on Darwin
Date: Thu, 23 Mar 2023 15:49:44 +0000
Message-ID: <216466.r1354944009@nixpkgs.nixlore.dev>
In-Reply-To: <216466@nixpkgs.nixlore.dev>
References: <216466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216466#pullrequestreview-1354944009
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm that this builds and that the resulting binary can `build` an example machine manifest (https://github.com/linuxkit/linuxkit/blob/eb81457111f31c0f5b57e21883a463b7c900399f/linuxkit.yml) and `run` the built image on the macos virtualization framework.

Reviewed-by: nicknovitski <nicknovitski@users.noreply.github.com>
