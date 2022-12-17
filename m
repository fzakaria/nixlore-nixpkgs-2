From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Sat, 17 Dec 2022 06:00:30 +0000
Message-ID: <205351.c1356059458@nixpkgs.nixlore.dev>
In-Reply-To: <205351@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351#issuecomment-1356059458
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked the logs and the failures do not look related. In particular, the python3.9 builds of TF/JAX were auto-killed, possibly due to OOM issues but they appear to be building fine with python3.10 so I don't think that's an issue.

I'll proceed with merging. Thanks for all your hard work @jmillerpdt -- this is a good step forward!
