From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [22.05] Miscellaneous security patches/backports
Date: Mon, 22 Aug 2022 21:54:58 +0000
Message-ID: <187893.r1081196493@nixpkgs.nixlore.dev>
In-Reply-To: <187893@nixpkgs.nixlore.dev>
References: <187893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187893#pullrequestreview-1081196493
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The libtiff commit does *not* address all three vulnerabilities. It only fixes CVE-2022-2869.

Note the MR linked from the issues (https://gitlab.com/libtiff/libtiff/-/merge_requests/294) consists of *three* commits. If you were targeting the combined result, that would have been the merge commit https://gitlab.com/libtiff/libtiff/-/commit/d46af879bc4e789f95a7828fa566f61700954393

Source: personally trying the poc for each of the issues with the patched and unpatched libtiff.
