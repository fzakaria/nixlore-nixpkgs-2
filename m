From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SpamAssassin broken due to failures when compiling rules
Date: Thu, 09 Feb 2023 08:25:35 +0000
Message-ID: <215463.c1423807002@nixpkgs.nixlore.dev>
In-Reply-To: <215463@nixpkgs.nixlore.dev>
References: <215463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215463#issuecomment-1423807002
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory, this could be addressed by making libxcrypt available when compiling rules, but care must probably also be taken so that the dynamic linker can find it at rule run-time.
