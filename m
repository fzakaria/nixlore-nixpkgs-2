From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pyinstrument: 4.4.0 -> 4.5.0
Date: Thu, 15 Jun 2023 11:37:01 +0000
Message-ID: <237108.c1592877437@nixpkgs.nixlore.dev>
In-Reply-To: <237108@nixpkgs.nixlore.dev>
References: <237108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237108#issuecomment-1592877437
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do need telemetry by default?

It an optional dependency. If we don't add it then users can not use the [`OpenTelemetryExtension`](https://strawberry.rocks/docs/extensions/opentelemetry#opentelemetryextension) in their applications.
