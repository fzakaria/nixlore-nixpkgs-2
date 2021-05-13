From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 13 May 2021 18:50:04 +0000
Message-ID: <122068.c840760246@nixpkgs.nixlore.dev>
In-Reply-To: <122068@nixpkgs.nixlore.dev>
References: <122068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122068#issuecomment-840760246
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal is to have this merged tomorrow, so that we can have another staging-next cycle for ZHF.

#111487 probably should have been postponed until after the release (or merged much ealier), as it's essentially darwin's `stdenv.cc` and probably should be considered a "release critical package" for darwin. The goal of pushing staging changes and updates so far out is that the timeline would be a lot less stressful (both in terms of man-hours and infrastructure resources) having multiple staging cycles to fix regressions. Now we are doing `darwin-stdenv` rebuilds in staging-next :(.

For the release retrospective, I'll bring up including llvm as a release critical package, as mac is frequently mentioned as a supported platform. (we don't have an official support-tier system, but our PR CI includes it, so I would say it's tier 1)
