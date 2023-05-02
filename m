From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Tue, 02 May 2023 15:45:55 +0000
Message-ID: <224927.c1531705388@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#issuecomment-1531705388
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird - looks like cuda-samples in your nixpkgs-review didn't pick up the change I made [here](https://github.com/NixOS/nixpkgs/pull/224927/files#diff-627a64381263f7aba89e5cc83f8f94c44ac2f0504bc89408a5820888c773d205R2) to fix gcc at 11. The error in your log is the same that I had before the change. Cuda-samples seemed to be happy with 11, though, and avoided the need for `-allow-unsupported-compiler`.
