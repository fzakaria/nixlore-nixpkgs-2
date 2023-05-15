From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Mon, 15 May 2023 16:50:55 +0000
Message-ID: <210685.c1548207615@nixpkgs.nixlore.dev>
In-Reply-To: <210685@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#issuecomment-1548207615
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found out that `buildFHSUserEnv` was deprecated in favor of `buildFHSEnv`.
