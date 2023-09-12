From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 116.0.5845.179-1 -> 116.0.5845.187-1
Date: Tue, 12 Sep 2023 19:45:55 +0000
Message-ID: <254777.c1716319184@nixpkgs.nixlore.dev>
In-Reply-To: <254777@nixpkgs.nixlore.dev>
References: <254777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254777#issuecomment-1716319184
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this might not actually address CVE-2023-4863 since chromium in nixpkgs doesn't use the vendored libwebp, and the fixed libwebp is currently only in staging-next.

See https://github.com/NixOS/nixpkgs/issues/254798
