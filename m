From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: copy libgcc_s.so from .lib output if it exists
Date: Mon, 09 Jan 2023 10:34:48 +0000
Message-ID: <209055.r1240256395@nixpkgs.nixlore.dev>
In-Reply-To: <209055@nixpkgs.nixlore.dev>
References: <209055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209055#pullrequestreview-1240256395
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm okay with this PR minus the three lines I suggest deleting below.  They defeat an important sanity check in `stdenv`.  Do we really need to nuke the references?
