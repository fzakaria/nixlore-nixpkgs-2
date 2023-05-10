From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector: 0.76.1 -> 0.77.0
Date: Wed, 10 May 2023 08:51:21 +0000
Message-ID: <230836.c1541604861@nixpkgs.nixlore.dev>
In-Reply-To: <230836@nixpkgs.nixlore.dev>
References: <230836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230836#issuecomment-1541604861
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added the small update patch and raised an issue upstream

https://github.com/open-telemetry/opentelemetry-collector/issues/7668

drafted until built by aarch64-darwin machine to make sure this is truly fixed.
I only updated go-m1cpu directly so might also need to update gopsutil if it doesn't inherit that updated version

---

I forgot to add the files :facepalm: either way I changed the patch to update all references to go-m1cpu
