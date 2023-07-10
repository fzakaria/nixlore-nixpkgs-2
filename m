From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-06
Date: Mon, 10 Jul 2023 01:01:41 +0000
Message-ID: <241951.c1627898852@nixpkgs.nixlore.dev>
In-Reply-To: <241951@nixpkgs.nixlore.dev>
References: <241951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241951#issuecomment-1627898852
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilds for the Darwin stdenv are done for both x86_64-darwin and aarch64-darwin, confirming the changes worked and did not break the stdenv bootstrap. I was able to build pyicu on aarch64-darwin. Building pyicu x86_64-darwin is still in progress, but I feel pretty confident it should build.
