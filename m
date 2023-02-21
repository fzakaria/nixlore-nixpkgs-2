From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: sensible test timeouts
Date: Tue, 21 Feb 2023 18:25:40 +0000
Message-ID: <216658.c1438919954@nixpkgs.nixlore.dev>
In-Reply-To: <216658@nixpkgs.nixlore.dev>
References: <216658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216658#issuecomment-1438919954
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mentioned on chat but for reference, this is problematic as apparently hydra will apply the limit from the top-level step in the job to **all** steps performed for that job.  For example, the 1h timeouts of clang build: https://hydra.nixos.org/build/210073498#tabs-buildsteps
