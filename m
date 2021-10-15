From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: enable wayland usage without xwayland
Date: Fri, 15 Oct 2021 18:15:38 +0000
Message-ID: <128290.c944501845@nixpkgs.nixlore.dev>
In-Reply-To: <128290@nixpkgs.nixlore.dev>
References: <128290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128290#issuecomment-944501845
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the Darwin build because `wayland` is not available on macOS.
