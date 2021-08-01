From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcanberra/libcanberra-gtk2: fix build on darwin
Date: Sun, 01 Aug 2021 05:10:36 +0000
Message-ID: <132262.c890452152@nixpkgs.nixlore.dev>
In-Reply-To: <132262@nixpkgs.nixlore.dev>
References: <132262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132262#issuecomment-890452152
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All those skipped packages should be packages that require `libcanberra-gtk3`, and this PR still marks it as broken, so they won't build until `gtk3-x11` is fixed.
