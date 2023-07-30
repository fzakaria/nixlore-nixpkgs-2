From: "tnichols217" <tnichols217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: update payload request and URL of download
Date: Sun, 30 Jul 2023 15:04:49 +0000
Message-ID: <246074.c1657196040@nixpkgs.nixlore.dev>
In-Reply-To: <246074@nixpkgs.nixlore.dev>
References: <246074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246074#issuecomment-1657196040
X-GitHub-Login: tnichols217
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run the first curl manually, it definitely gives me a sw.cloud domain instead of just the sw. Without changing the hostname the curl completely fails. Could this be a regional thing and maybe we should remove the host altogether from the curl command?
