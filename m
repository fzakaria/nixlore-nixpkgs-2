From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 116.0.5845.179 -> 116.0.5845.187
Date: Tue, 12 Sep 2023 19:47:43 +0000
Message-ID: <254702.c1716321448@nixpkgs.nixlore.dev>
In-Reply-To: <254702@nixpkgs.nixlore.dev>
References: <254702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254702#issuecomment-1716321448
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this might not actually address CVE-2023-4863 since chromium in nixpkgs doesn't use the vendored libwebp, and the fixed libwebp is currently only in staging-next.

See https://github.com/NixOS/nixpkgs/issues/254798
