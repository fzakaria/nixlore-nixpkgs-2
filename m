From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Disable tests that fail on ZFS with formD normalization
Date: Sat, 17 Sep 2022 02:09:39 +0000
Message-ID: <191423.c1249977106@nixpkgs.nixlore.dev>
In-Reply-To: <191423@nixpkgs.nixlore.dev>
References: <191423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191423#issuecomment-1249977106
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At a glance, it looks like these all have to do with Unicode file names -- what are your zpool/dataset options for UTF-8 normalization, if any?
