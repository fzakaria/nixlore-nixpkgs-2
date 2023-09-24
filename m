From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentelemetry-collector-contrib: 0.78.0 -> 0.87.0
Date: Sun, 24 Sep 2023 22:16:34 +0000
Message-ID: <255969.c1732682424@nixpkgs.nixlore.dev>
In-Reply-To: <255969@nixpkgs.nixlore.dev>
References: <255969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255969#issuecomment-1732682424
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah upstream still has it disabled for the binaries even on `0.85.0`: https://github.com/open-telemetry/opentelemetry-collector-contrib/blob/70c334ba4970b6b89f1b1cc2d94501ee8837a968/Makefile#L293C15-L293C15

If it's required for the tests, we can set it only for the build, and leave it unset for the check.
