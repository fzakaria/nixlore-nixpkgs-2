From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Blender OpenCL GPU acceleration?
Date: Thu, 09 Jul 2020 18:46:09 +0000
Message-ID: <92219.c656290869@nixpkgs.nixlore.dev>
In-Reply-To: <92219@nixpkgs.nixlore.dev>
References: <92219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92219#issuecomment-656290869
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you don't need to worry about the Hydra. Worst case ROCm expressions will be not built on it, but at least they will be in sync with the rest of nixpkgs.

> it takes quite a long time for PRs to be merged into nixpkgs

I'm sorry to hear that. It's often the case that some changes just don't have enough manpower with relevant interests or hardware to do the peer review properly. However, it seems like there are some interested people in this issue.
