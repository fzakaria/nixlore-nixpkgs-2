From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Fri, 25 Sep 2020 20:28:51 +0000
Message-ID: <89793.c699139538@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-699139538
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GitHub UI problem got easily fixed by the retargeting dance seen above.  I don't think undoing the merge of master would help anything, and master gets merged to staging anyway regularly (often indirectly through staging-next).  If such a merge breaks some package, it's surely better to find it _before_ merging this PR to staging (but I don't think it should be common).
