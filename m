From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.torchWithRocm: 2.0.0 unnecessarily requires unfree dependencies
Date: Tue, 10 Oct 2023 23:11:01 +0000
Message-ID: <224689.c1756421459@nixpkgs.nixlore.dev>
In-Reply-To: <224689@nixpkgs.nixlore.dev>
References: <224689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224689#issuecomment-1756421459
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, with the new ROCm updates, I've only made it worse.
We can't seem to reasonably patch `hsa-amd-aqlprofile` out of `rocprofiler` anymore.
