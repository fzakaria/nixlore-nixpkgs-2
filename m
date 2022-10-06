From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cudatoolkit: introduce 11.8.0
Date: Thu, 06 Oct 2022 06:01:36 +0000
Message-ID: <194705.c1269373524@nixpkgs.nixlore.dev>
In-Reply-To: <194705@nixpkgs.nixlore.dev>
References: <194705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194705#issuecomment-1269373524
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR also fix evaluation breakage of cudnn and tensorrt when the cudaVersion is not listed in any supported versions of those libraries. https://github.com/NixOS/nixpkgs/pull/192958 partially fixes the problem.
