From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pandoc: init at 2.4
Date: Sat, 12 Apr 2025 15:13:52 +0000
Message-ID: <222053.c2798869601@nixpkgs.nixlore.dev>
In-Reply-To: <222053@nixpkgs.nixlore.dev>
References: <222053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222053#issuecomment-2798869601
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing eval appears not to be due to your derivation and rather due to plumbum's. There's an infinite recursion issue somewhere.
