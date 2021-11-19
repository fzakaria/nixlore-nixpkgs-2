From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pmbootstrap: 1.30.0 -> 1.39.0
Date: Fri, 19 Nov 2021 16:00:24 +0000
Message-ID: <146576.c974195918@nixpkgs.nixlore.dev>
In-Reply-To: <146576@nixpkgs.nixlore.dev>
References: <146576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146576#issuecomment-974195918
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure on the root cause of `aarch64-darwin` breakage, but the logs suggest that `pmbootstrap` or Alpine have problems with 64-bit ARM architecture detection.
