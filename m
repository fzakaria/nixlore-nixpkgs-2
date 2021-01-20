From: "giolekva" <giolekva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: k3sVersion 1.19.4-k3s1 -> 1.20.0+k3s2
Date: Wed, 20 Jan 2021 06:30:56 +0000
Message-ID: <109253.c763371128@nixpkgs.nixlore.dev>
In-Reply-To: <109253@nixpkgs.nixlore.dev>
References: <109253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109253#issuecomment-763371128
X-GitHub-Login: giolekva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR does not change the version of k3d to download and build, hence no hash change required.
The way k3d works is, it downloads prebuilt k3s on first use and I'm bumping up the k3s version not k3d.
