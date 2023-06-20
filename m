From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Tue, 20 Jun 2023 02:11:10 +0000
Message-ID: <238622.c1598016645@nixpkgs.nixlore.dev>
In-Reply-To: <238622@nixpkgs.nixlore.dev>
References: <238622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238622#issuecomment-1598016645
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tiny-cuda-nn is hopefully fixed by #238619.
kmapper is to be flagged as broken #235004
nvidia-thrust fails to build, but there's an open PR to upgrade it: #224868

@samuela, @SomeoneSerge - can we call this ready for a merge?
