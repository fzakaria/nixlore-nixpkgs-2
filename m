From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Tue, 02 May 2023 21:27:47 +0000
Message-ID: <224927.c1532176803@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#issuecomment-1532176803
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> look at jaxlib further or pin to 11_7?

@nviets I think it's OK if you pin it yourself in this PR. It'll be the next committer's responsibility to try and remove the override later, and in the meanwhile we'll be getting larger closure sizes (because of multiple cuda versions), but that's probably better than stalling the PR for weeks...
