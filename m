From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentracing-cpp: 1.5.1 -> 1.6.0
Date: Wed, 18 Oct 2023 16:09:27 +0000
Message-ID: <104567.c1768862621@nixpkgs.nixlore.dev>
In-Reply-To: <104567@nixpkgs.nixlore.dev>
References: <104567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104567#issuecomment-1768862621
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I just missed that commit. So can we maintain two versions of opentracing-cpp, 1.6.0 (or newer if any) and 1.5.1 for lightstep-tracer-cpp or mark lightstep-tracer-cpp broken (Perhaps this is a more aggressive option, but remove lightstep-tracer-cpp since it seems as if the package is not referenced by any other packages in this repository)?
