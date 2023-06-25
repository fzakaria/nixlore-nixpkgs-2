From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_21: init at 1.21rc3
Date: Sun, 25 Jun 2023 16:07:34 +0000
Message-ID: <238100.c1606145190@nixpkgs.nixlore.dev>
In-Reply-To: <238100@nixpkgs.nixlore.dev>
References: <238100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238100#issuecomment-1606145190
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go 1.21 will download and run any Go toolchain built code references by default. I think this is something NixOS should disable, or at minimum communicate about. I'm not even convinced this behavior will work out of the box on NixOS since the `go` downloaded toolchains will presumably be pre-build and dynamically linked (this is conjecture).  
See [Go Toolchains](https://tip.golang.org/doc/toolchain). The [Go toolchain selection](https://tip.golang.org/doc/toolchain#select) section should be enough for a quick overview.

Has this been discussed? Is there a NixOS policy that applies here?  
Has this feature been tested?
