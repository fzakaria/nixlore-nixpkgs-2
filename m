From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk: fix missing immodules.cache
Date: Thu, 12 May 2022 11:48:31 +0000
Message-ID: <172616.c1124894190@nixpkgs.nixlore.dev>
In-Reply-To: <172616@nixpkgs.nixlore.dev>
References: <172616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172616#issuecomment-1124894190
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be gated to not break cross-compilation (or even better, use the application from the native platform). Ok with the first option though, I can look into fixing it properly later.
