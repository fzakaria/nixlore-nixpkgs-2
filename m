From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.installer.*: disable documentation
Date: Sun, 15 Jan 2023 16:11:21 +0000
Message-ID: <210930.c1383189824@nixpkgs.nixlore.dev>
In-Reply-To: <210930@nixpkgs.nixlore.dev>
References: <210930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210930#issuecomment-1383189824
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if the tests don't do anything to the manual that changes its contents vs hydra builds we could possibly add the entire manual to the installer closure. haven't checked that. anything that avoids the actual build would help a lot.
