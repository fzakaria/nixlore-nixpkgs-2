From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bootstrapFiles` should be updated periodically to avoid arcane bugs in stale binaries
Date: Thu, 26 Oct 2023 15:12:56 +0000
Message-ID: <253713.c1781327174@nixpkgs.nixlore.dev>
In-Reply-To: <253713@nixpkgs.nixlore.dev>
References: <253713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253713#issuecomment-1781327174
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What coordination is lacking? Isn't it a case of downloading the latest builds of stdenvBootstrapTools (and maybe the cross versions for non-Hydra architectures), uploading them to tarballs.nixos.org, and updating the URLs and hashes?  What is it that you need from other people?
