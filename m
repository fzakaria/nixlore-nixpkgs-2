From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-docker: 2.0.3 -> 2.5.0
Date: Wed, 06 Jan 2021 21:58:48 +0000
Message-ID: <108607.c755738759@nixpkgs.nixlore.dev>
In-Reply-To: <108607@nixpkgs.nixlore.dev>
References: <108607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108607#issuecomment-755738759
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up having to test this in my own config to make sure that `docker run --gpus all` and `docker run --runtime nvidia` work, and they do.
