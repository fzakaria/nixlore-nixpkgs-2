From: "rguevara84" <rguevara84@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-kafka: init at v0.2.12
Date: Wed, 03 Feb 2021 07:05:32 +0000
Message-ID: <111301.c772286439@nixpkgs.nixlore.dev>
In-Reply-To: <111301@nixpkgs.nixlore.dev>
References: <111301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111301#issuecomment-772286439
X-GitHub-Login: rguevara84
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the process for this case where the vendor files are missing, locally I had to run `go mod vendor`, I see there is an option for go modules to force the dependencies to be downloaded, but that kind of applies to all providers, how can I enable that flag just for a single provider. https://nixos.org/manual/nixpkgs/stable/#ex-buildGoModule
`runVend = true;`
