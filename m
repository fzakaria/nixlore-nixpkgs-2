From: "nyanotech" <nyanotech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.certifi: allow not overriding ca bundle
Date: Sat, 17 Jun 2023 00:48:52 +0000
Message-ID: <238091.c1595531576@nixpkgs.nixlore.dev>
In-Reply-To: <238091@nixpkgs.nixlore.dev>
References: <238091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238091#issuecomment-1595531576
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a quick look and i don't think any of the other dependents of certifi are impacted by this issue.

I'm probably gonna be dropping this in favor of just patching syncplay: https://github.com/NixOS/nixpkgs/pull/238076
