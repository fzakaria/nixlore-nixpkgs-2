From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ethminer: provide a CUDA-free version
Date: Tue, 27 Apr 2021 19:26:44 +0000
Message-ID: <120588.r646274609@nixpkgs.nixlore.dev>
In-Reply-To: <120588@nixpkgs.nixlore.dev>
References: <120588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120588#pullrequestreview-646274609
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's nice to have have derivations buildable without CUDA support as well. LGTM. I added one small suggestion to use `cudaSupport`, since it is more standardized in nixpkgs.
