From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cffi: patch closures to work on M1 machines
Date: Tue, 04 Oct 2022 14:18:14 +0000
Message-ID: <187636.c1267079863@nixpkgs.nixlore.dev>
In-Reply-To: <187636@nixpkgs.nixlore.dev>
References: <187636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187636#issuecomment-1267079863
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my understanding(?) Apple doesn't ship the actual libffi in the SDK and what I pulled (a .tbd) is a trampoline that loads the OS-tied version(?)
