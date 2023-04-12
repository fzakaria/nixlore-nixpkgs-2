From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: pass pkg-config to more packages
Date: Wed, 12 Apr 2023 09:26:22 +0000
Message-ID: <225861.c1504953711@nixpkgs.nixlore.dev>
In-Reply-To: <225861@nixpkgs.nixlore.dev>
References: <225861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225861#issuecomment-1504953711
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could also be justified to always add `pkg-config` to the native-build-inputs for every override. I dont think it would hurt since it is only used during building. So maybe we could get rid of `addToBuildInputs`.
