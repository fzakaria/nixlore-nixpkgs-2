From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdatachannel: init at 0.18.5
Date: Tue, 20 Jun 2023 19:19:32 +0000
Message-ID: <237099.c1599373857@nixpkgs.nixlore.dev>
In-Reply-To: <237099@nixpkgs.nixlore.dev>
References: <237099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237099#issuecomment-1599373857
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `usrsctp` from NixPkgs (rather than the vendored one) breaks WHIP audio: I get strange audio cracks when streaming to a WHIP server with Opus.

I am going to investigate why before continuing this PR.

Thank you for the plog derivation, ~~I will open another pull request~~ opened at https://github.com/NixOS/nixpkgs/pull/238806.
