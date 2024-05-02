From: "mikunimaru" <mikunimaru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Thu, 02 May 2024 05:01:14 +0000
Message-ID: <251706.c2089583952@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#issuecomment-2089583952
X-GitHub-Login: mikunimaru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the derivation is a build of google/mozc and has nothing ibus-specific as far as I can tell)

bazelTargets are different for mozc and ibus-mozc.
Also, the repositories for ibus are google/mozc and fcitx5 are fcitx/mozc.
Therefore, each pull request is completely unrelated and does not affect each other.
