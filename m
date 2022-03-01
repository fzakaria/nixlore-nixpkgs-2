From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Tue, 01 Mar 2022 13:57:35 +0000
Message-ID: <157056.c1055467615@nixpkgs.nixlore.dev>
In-Reply-To: <157056@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#issuecomment-1055467615
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @Ericson2314's comment that `lib` should not be overridable. Injecting things into `lib` seems a wrong approach, since you can also define whatever new functionality you want *outside* of `lib`, with less confusion. If there are exceptions (like `blocklistedLicenses`) then those should be fixed.
