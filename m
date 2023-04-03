From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: provide NixOS module options for macos-builder.nix
Date: Mon, 03 Apr 2023 14:28:01 +0000
Message-ID: <224479.c1494431622@nixpkgs.nixlore.dev>
In-Reply-To: <224479@nixpkgs.nixlore.dev>
References: <224479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224479#issuecomment-1494431622
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the main thing I would suggest is to add the following two things to the documentation:

- if one deviates from the default settings the builder will not be cached

- one can bootstrap an (uncached) non-default builder using the (cached) default builder
