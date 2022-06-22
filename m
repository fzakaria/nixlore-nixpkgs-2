From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] js8call: init at 2.2.0
Date: Wed, 22 Jun 2022 22:22:03 +0000
Message-ID: <178374.c1163673842@nixpkgs.nixlore.dev>
In-Reply-To: <178374@nixpkgs.nixlore.dev>
References: <178374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178374#issuecomment-1163673842
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks all for the feedback.

@legendofmiracles I was able to split out the buildInputs/nativeBuildInputs out properly, there was some confusion due to how cmake was set up to link to hamlib, which required an additional patch to CMakeLists.txt.
