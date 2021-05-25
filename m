From: "mkaply" <mkaply@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow Firefox telemetry
Date: Tue, 25 May 2021 01:13:14 +0000
Message-ID: <121826.c847457875@nixpkgs.nixlore.dev>
In-Reply-To: <121826@nixpkgs.nixlore.dev>
References: <121826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121826#issuecomment-847457875
X-GitHub-Login: mkaply
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes MOZILLA_OFFICIAL sets MOZ_TELEMETRY_REPORTING

We also discovered another one you should set  - MOZ_REQUIRE_SIGNING=1

We're working to make sure that gets set with MOZILLA_OFFICIAL as well

And please don't copy librewolf :)
