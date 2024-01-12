From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Fri, 12 Jan 2024 19:46:32 +0000
Message-ID: <190129.c1889860428@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1889860428
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still working on darwin, which was 100x more painful than I naively anticipated, but it's getting close.  I have stage0 passing tests on aarch64, but unfortunately this darwin builder is extremely slow at x64, so I haven't been able to fully build that.  There was nothing arch specific so far, so :crossed_fingers:.
