From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Thu, 08 Feb 2024 17:55:28 +0000
Message-ID: <244907.r1870863131@nixpkgs.nixlore.dev>
In-Reply-To: <244907@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#pullrequestreview-1870863131
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a quick review, not a complete one, esp wrt docs.

The `installBootloader` default value should be replaced by a general warning system for warnings that are displayed in the activation log. I believe this affects how the direct boot / no boot situation should be handled. This PR adds more tech debt on top of that, complicating the situation; see my comment on the code.

nitpick: The documentation team prefers a single sentence per line.
