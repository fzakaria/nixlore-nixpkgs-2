From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dvc: add missing dependency for GCS support
Date: Mon, 20 Jun 2022 09:58:56 +0000
Message-ID: <178263.c1160235213@nixpkgs.nixlore.dev>
In-Reply-To: <178263@nixpkgs.nixlore.dev>
References: <178263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178263#issuecomment-1160235213
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @carlthome! :wave:

Please fill in the PR template, so reviewers know what you have and haven't done yet.

The diff looks good to me, but I couldn't test it, because `dvc` doesn't build for an unrelated reason:

> ERROR: Could not find a version that satisfies the requirement dvc-render==0.0.5 (from dvc) (from versions: none)
> ERROR: No matching distribution found for dvc-render==0.0.5
