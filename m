From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Sun, 30 Apr 2023 15:39:29 +0000
Message-ID: <224927.c1529056435@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#issuecomment-1529056435
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela - cuda-samples wants gcc11. Should the changes be included in this PR or submitted separately? Feel free to weigh in any cleanup required.

@SomeoneSerge - I also tried the `-allow-unsupported-compiler` flag and ran into similar errors. gcc11 seems like the way to go.
