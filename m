From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.gio & haskellPackages.gtk Fixes
Date: Fri, 28 Apr 2023 11:44:09 +0000
Message-ID: <227690.c1527439285@nixpkgs.nixlore.dev>
In-Reply-To: <227690@nixpkgs.nixlore.dev>
References: <227690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227690#issuecomment-1527439285
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized that this PR breaks eval on darwin because of the selinux dependency.
