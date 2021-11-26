From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Disable bash tracing
Date: Fri, 26 Nov 2021 13:38:24 +0000
Message-ID: <147498.c979985032@nixpkgs.nixlore.dev>
In-Reply-To: <147498@nixpkgs.nixlore.dev>
References: <147498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147498#issuecomment-979985032
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok well for a middle ground, how do you feel about adding `security.acme.enableDebugLogs` (or similar), and defaulting it to true? That way users who run into issues on their first few runs will have clear logs of what went wrong, and those with working systems with lots of logs can disable it.
