From: "sylk0s" <sylk0s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust-rover: init at 2023.2-EAP
Date: Thu, 14 Sep 2023 23:33:45 +0000
Message-ID: <255171.c1720284963@nixpkgs.nixlore.dev>
In-Reply-To: <255171@nixpkgs.nixlore.dev>
References: <255171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255171#issuecomment-1720284963
X-GitHub-Login: sylk0s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So... my guess is that the error here is coming from the lack of darwin entry for RustRover in the versions.json? I'm not familiar with MACOS/darwin, so I didn't add a darwin entry and everything seemed to work fine regardless. Otherwise I'm not sure why the ofborg-eval isn't working. Feedback here would be appreciated :3
