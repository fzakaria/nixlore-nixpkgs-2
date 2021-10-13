From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: Propagate only the `cudatoolkit.lib` output
Date: Wed, 13 Oct 2021 13:57:25 +0000
Message-ID: <141504.c942334785@nixpkgs.nixlore.dev>
In-Reply-To: <141504@nixpkgs.nixlore.dev>
References: <141504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141504#issuecomment-942334785
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was inspecting the built `result` using the wrong symlink. Please disregard this. I'm certain there are quite a few libraries that won't run correctly if linked only against `libcudart.so`.
