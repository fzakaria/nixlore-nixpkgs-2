From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: showoff
Date: Thu, 15 Jun 2023 11:29:12 +0000
Message-ID: <237882.c1592868465@nixpkgs.nixlore.dev>
In-Reply-To: <237882@nixpkgs.nixlore.dev>
References: <237882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237882#issuecomment-1592868465
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed locally with these changes (and updates) https://github.com/jficz/nixpkgs/tree/fix-showoff

This update is x86_64-only so it can't (shouldn't) be pulled to upstream nixpkgs.

(also added a missing dependency `rexml`)
