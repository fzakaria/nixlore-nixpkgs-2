From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] R: 4.0.4 -> 4.1.0
Date: Fri, 13 Aug 2021 13:38:08 +0000
Message-ID: <127798.c898463847@nixpkgs.nixlore.dev>
In-Reply-To: <127798@nixpkgs.nixlore.dev>
References: <127798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127798#issuecomment-898463847
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c The Sage distribution is still on R 3.6.3 (17 months old), so I doubt it. AFAICT, it depends on R via `rpy2` and, judging by https://rpy2.github.io/doc/latest/html/changes.html, they seem good at maintaining R compatibility. We just need to update `rpy2` every so often.
