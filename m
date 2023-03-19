From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: apply options preprocessing to full manual
Date: Sun, 19 Mar 2023 12:01:24 +0000
Message-ID: <221022.c1475225219@nixpkgs.nixlore.dev>
In-Reply-To: <221022@nixpkgs.nixlore.dev>
References: <221022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221022#issuecomment-1475225219
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this verifiably fixes an error in the docs build when docbook options are present. without this applied the build fails at docbook schema validation because `nixos:option-description` elements haven't been processed as expected.
