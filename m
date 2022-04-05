From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustfmt: stop pretending we're on nightly
Date: Tue, 05 Apr 2022 22:00:19 +0000
Message-ID: <167431.c1089415991@nixpkgs.nixlore.dev>
In-Reply-To: <167431@nixpkgs.nixlore.dev>
References: <167431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167431#issuecomment-1089415991
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still broken: indradb (missing PROTOC binary, probably hasn't built ever?) and bindgen (looks like rustfmt started rewriting doc comments, which broke tests)
