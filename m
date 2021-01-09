From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] Network manager crash in i3gaps
Date: Sat, 09 Jan 2021 04:12:43 +0000
Message-ID: <108624.c757092239@nixpkgs.nixlore.dev>
In-Reply-To: <108624@nixpkgs.nixlore.dev>
References: <108624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108624#issuecomment-757092239
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the same fix from i3 can be applied here, backport this commit to 20.09: https://github.com/NixOS/nixpkgs/commit/9190daba45c50e7c704aedcfb7438ef4938c0343#diff-7cb3a901a6ef0400193cdd9612a05b4fde580d93eeec2a1d2817b29596e7389d

The issue seems to be version 4.18.2, 4.18.3 should be fine.
