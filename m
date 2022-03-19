From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: run update-hashes.sh to update hashes
Date: Sat, 19 Mar 2022 21:32:27 +0000
Message-ID: <164878.c1073114979@nixpkgs.nixlore.dev>
In-Reply-To: <164878@nixpkgs.nixlore.dev>
References: <164878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164878#issuecomment-1073114979
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said in https://github.com/NixOS/nixpkgs/pull/162070#issuecomment-1054959741, with 1.59 in staging this hash will be incorrect and it causes a merge conflict as well.

Reverted in https://github.com/NixOS/nixpkgs/commit/6b5006b249f007141692a3f294b01b13414c7516.
