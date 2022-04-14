From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix CVE-2022-23853
Date: Thu, 14 Apr 2022 15:00:48 +0000
Message-ID: <167227.c1099277016@nixpkgs.nixlore.dev>
In-Reply-To: <167227@nixpkgs.nixlore.dev>
References: <167227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167227#issuecomment-1099277016
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to author & code reviewers: Correct naming a patch with its CVE identifier will stop it from being reported again. Use the `name` attr in `fetchpatch`. Example: `fetchpatch { name = "CVE-2022-12345"; ... }`
