From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podman: add nvidia runtime support
Date: Fri, 08 Jan 2021 00:20:10 +0000
Message-ID: <108547.c756467333@nixpkgs.nixlore.dev>
In-Reply-To: <108547@nixpkgs.nixlore.dev>
References: <108547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108547#issuecomment-756467333
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq I ended up having to add `runc` because that's being invoked by the new `nvidia-container-runtime` update I made in another PR. This could use another review.
