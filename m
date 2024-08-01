From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NOT A NIXPKGS BUG nor the cause of any failure stdenv: `pop_var_context: head of shell_variables not a function context`
Date: Thu, 01 Aug 2024 14:39:21 +0000
Message-ID: <214822.c2263245909@nixpkgs.nixlore.dev>
In-Reply-To: <214822@nixpkgs.nixlore.dev>
References: <214822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214822#issuecomment-2263245909
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I backported the upstream fix in https://github.com/NixOS/nixpkgs/pull/331540. It looks like only one part of that commit was relevant to this bug, so it applies pretty cleanly.
