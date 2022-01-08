From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sniproxy: remove unused logDir option
Date: Sat, 08 Jan 2022 19:07:53 +0000
Message-ID: <153901.c1008107555@nixpkgs.nixlore.dev>
In-Reply-To: <153901@nixpkgs.nixlore.dev>
References: <153901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153901#issuecomment-1008107555
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not familiar with sniproxy, but how to configure where the application logs to in the first place? It surely won't follow `LogsDirectory`, which would be a awesome.

See the example for `services.sniproxy.config`.
It can be configured to log to a file or syslog, but it's up to the user to configure. 

Considering all these examples, keeping the log folder creation, but moving it to `LogsDirectory=` (and getting rid of the option) makes things more aligned with the rest of nixpkgs.
