From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.greeclimate: 0.12.5 -> 1.0.0
Date: Sun, 21 Nov 2021 11:00:38 +0000
Message-ID: <146833.r811907017@nixpkgs.nixlore.dev>
In-Reply-To: <146833@nixpkgs.nixlore.dev>
References: <146833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146833#pullrequestreview-811907017
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For darwin, the solution could be a s simple as adding `  __darwinAllowLocalNetworking = true;
` but as I don't have a darwin-based system available, it's pure speculation.

Change looks good to me (as Home Assistant is primary focusing on x86_64 and arm).

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
