From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: patch CVE-2021-3520 and null pointer dereference
Date: Sat, 29 May 2021 11:37:45 +0000
Message-ID: <124567.c850818592@nixpkgs.nixlore.dev>
In-Reply-To: <124567@nixpkgs.nixlore.dev>
References: <124567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124567#issuecomment-850818592
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - patch selection LGTM (though I would usually give all patches a `name = `, even if it's just `avoid-null-pointer-dereference.patch`)
 - builds for me, nixos x86_64, macos 10.15
 - **but** this really needs to be directed at `staging`, not `master`, due to its huge rebuild footprint
