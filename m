From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharness: use resholvePackage
Date: Tue, 01 Feb 2022 10:48:28 +0000
Message-ID: <157645.c1026708955@nixpkgs.nixlore.dev>
In-Reply-To: <157645@nixpkgs.nixlore.dev>
References: <157645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157645#issuecomment-1026708955
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sharness is a special case in that it provides an extension mechanism via `sharnessExtensions`. So, it works more like a &lt;foo-lang&gt;-with-packages. I cannot comprehend the influence that your changes have on that. Won't end-users still have to specify dependencies for their extension scripts?

If so, I would say your change is harmless but not really helpful either.
