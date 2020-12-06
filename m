From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: support multiple `cargo` invocations
Date: Sun, 06 Dec 2020 05:41:54 +0000
Message-ID: <105825.c739459036@nixpkgs.nixlore.dev>
In-Reply-To: <105825@nixpkgs.nixlore.dev>
References: <105825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105825#issuecomment-739459036
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien of course. I'd like to integrate the changes made here with https://github.com/holochain/holochain/pull/438. The binaries there share a large portion of common dependencies so it is rather inefficient to use separate packages.
