From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome no longer builds in non-declarative configuration
Date: Sun, 30 Oct 2022 16:39:00 +0000
Message-ID: <198665.c1296298202@nixpkgs.nixlore.dev>
In-Reply-To: <198665@nixpkgs.nixlore.dev>
References: <198665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198665#issuecomment-1296298202
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the problem. 

I'll take a look on how this can be resolved. One problem that I see is the conflict between `settings` needing some default values *if* it's used to configure AdGuardHome, and an implicit way of detecting non-declarative configurations.
