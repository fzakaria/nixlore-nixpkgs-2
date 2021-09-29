From: "mx-psi" <mx-psi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector: 0.31.0 -> 0.33.0
Date: Wed, 29 Sep 2021 08:46:18 +0000
Message-ID: <135243.c929969532@nixpkgs.nixlore.dev>
In-Reply-To: <135243@nixpkgs.nixlore.dev>
References: <135243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135243#issuecomment-929969532
X-GitHub-Login: mx-psi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related upstream issue: open-telemetry/opentelemetry-collector-contrib#5425

You can get around this by building without cgo (passing `CGO_ENABLED=0` to the build command should work). Official OpenTelemetry Collector builds are done with `CGO_ENABLED=0`.
