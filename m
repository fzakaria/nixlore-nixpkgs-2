From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.14.4 -> 0.15.0
Date: Tue, 01 Dec 2020 06:30:25 +0000
Message-ID: <101326.c736253983@nixpkgs.nixlore.dev>
In-Reply-To: <101326@nixpkgs.nixlore.dev>
References: <101326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101326#issuecomment-736253983
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this update wasn't the issue.  For example, all the [timeouts here](https://hydra.nixos.org/build/131560211#tabs-buildsteps) looked the same and it was with 0.14.4.  I hope this will improve with big-parallel (PR #105345).
