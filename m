From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_latest: 14 -> 15
Date: Mon, 29 May 2023 14:00:54 +0000
Message-ID: <213202.c1567176176@nixpkgs.nixlore.dev>
In-Reply-To: <213202@nixpkgs.nixlore.dev>
References: <213202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213202#issuecomment-1567176176
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, the title is no longer accurate: `llvmPackages_latest` is already at 16.

Thanks. Is this issue still applicable? Is the scope changing to something else now that llvmPackages_latest is updated?

I talked with @alyssais and @toonn on Matrix about what to do for Darwin. The approach I’d like to take is to use the value of llvmPackages_lateset at the time of the bump. I understand now that tracking llvmPackages_latest directly would be a bad idea. I assume it would be prudent to wait on LLVM to finish releasing the scheduled patch releases to keep churn down and avoid imposing a requirement the updates go through staging because of Darwin (though it may not matter by the time the requisite PRs for #234710 are merged).
