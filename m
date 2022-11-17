From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvtop: fix build
Date: Thu, 17 Nov 2022 13:30:16 +0000
Message-ID: <201557.c1318640897@nixpkgs.nixlore.dev>
In-Reply-To: <201557@nixpkgs.nixlore.dev>
References: <201557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201557#issuecomment-1318640897
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 201557` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- nvtop
- nvtop-amd
- nvtop-nvidia

Can confirm that nvtop and nvtop-amd working as intended, no crashes.
I don't exactly understand what passthru entry is for (probably a smoke test) and how exactly it is working :exploding_head: , besides that changes LGTM.
