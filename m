From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: add update-script, (no-op) update 8.4.5 -> 8.4.6
Date: Thu, 14 Apr 2022 17:19:01 +0000
Message-ID: <168623.c1099433844@nixpkgs.nixlore.dev>
In-Reply-To: <168623@nixpkgs.nixlore.dev>
References: <168623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168623#issuecomment-1099433844
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fixes CVE-2022-24812

The entire diff is https://github.com/grafana/grafana/compare/v8.4.5...v8.4.6 and the CVE only applies to the enterprise edition.

Going to backport it anyways since I'd like to be able to perform future backports without manual intervention.
