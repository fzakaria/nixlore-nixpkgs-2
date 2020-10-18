From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: decouple nvidia_x11.persistenced
Date: Sun, 18 Oct 2020 18:24:02 +0000
Message-ID: <100538.c711358272@nixpkgs.nixlore.dev>
In-Reply-To: <100538@nixpkgs.nixlore.dev>
References: <100538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100538#issuecomment-711358272
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is more coherent anyway, `nvidia-persistenced` wouldn't do much wihtout the related service, so I'm not sure why we are blindly installing it for all users.
