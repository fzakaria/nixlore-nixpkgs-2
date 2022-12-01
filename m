From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Thu, 01 Dec 2022 20:53:45 +0000
Message-ID: <202408.c1334431161@nixpkgs.nixlore.dev>
In-Reply-To: <202408@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#issuecomment-1334431161
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change `jobClassLabel = lib.concatStringsSep " " ([""] ++ processCfg.jobClasses);` to `jobClassLabel = lib.concatStringsSep "-" ([""] ++ processCfg.jobClasses);` or `jobClassLabel = lib.concatStringsSep "," ([""] ++ processCfg.jobClasses);`?
