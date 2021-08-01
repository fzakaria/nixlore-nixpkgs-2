From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane: Add support for the unfree Fujitsu ScanSnap drivers
Date: Sun, 01 Aug 2021 11:45:36 +0000
Message-ID: <132074.c890504544@nixpkgs.nixlore.dev>
In-Reply-To: <132074@nixpkgs.nixlore.dev>
References: <132074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132074#issuecomment-890504544
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gonna merge now, can confirm it’s working on my machine.

heads up, libreoffice depends on `sane-backends` for some ungodly reason, so this change will make it rebuild.
