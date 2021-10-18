From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable pulumi gcp plugin SHA mismatch
Date: Mon, 18 Oct 2021 13:39:26 +0000
Message-ID: <141271.c945778527@nixpkgs.nixlore.dev>
In-Reply-To: <141271@nixpkgs.nixlore.dev>
References: <141271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141271#issuecomment-945778527
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologize, I've investigated this and we traced it to a GitHub Actions outage that caused re-running the release pipeline, and having the pulumi-resource-gcp-v5.22.0-linux-amd64.tar.gz binary overwritten. The new checksum can be trusted.
