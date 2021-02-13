From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: add criu support
Date: Sat, 13 Feb 2021 22:00:41 +0000
Message-ID: <112769.c778684115@nixpkgs.nixlore.dev>
In-Reply-To: <112769@nixpkgs.nixlore.dev>
References: <112769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112769#issuecomment-778684115
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`criu` is currently `x86_64-linux` only so this broke `crun` and the podman/buildah/crio wrappers on `aarch64-linux`.

I don't have any hardware I can use to see if `criu` is fine to use on `aarch64`.
