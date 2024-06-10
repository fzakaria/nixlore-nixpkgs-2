From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 10 Jun 2024 13:51:48 +0000
Message-ID: <248547.c2158437862@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-2158437862
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jeff-hykin I'd rather we moved the `LD_AUDIT` discussion into a separate issue, e.g. https://github.com/NixOS/bundlers/issues/18 (or maybe a new more general one under NixOS/nixpkgs/). The present PR as I see it offers a prospective way to address an issue in glibc introduced by lowering the priority of DT_RUNPATH compared to DT_RPATH. This is something we should bring upstream for discussion, and IMO the discussion would be more promising with the option merged in Nixpkgs.

@oxij would you like to team up on preparing the email to upstream?..
