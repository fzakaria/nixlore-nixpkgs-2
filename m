From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: 1.10.6 -> 1.10.7
Date: Sun, 31 Jan 2021 18:41:01 +0000
Message-ID: <111313.c770428886@nixpkgs.nixlore.dev>
In-Reply-To: <111313@nixpkgs.nixlore.dev>
References: <111313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111313#issuecomment-770428886
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think it's very unlikely it fixes CVE-2020-10809 - `decompress.c` in the 1.10 branch doesn't seem to have been given a non-trivial update since well before the CVE.
