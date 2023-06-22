From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c2ffi: unstable-2021-06-15 -> unstable-2023-06-08
Date: Thu, 22 Jun 2023 06:30:02 +0000
Message-ID: <238560.c1602079684@nixpkgs.nixlore.dev>
In-Reply-To: <238560@nixpkgs.nixlore.dev>
References: <238560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238560#issuecomment-1602079684
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look at the build checks in this PR with a grey box. Something like meta.broken = stdenv.isDarwin; would work to mark broken for darwin.
