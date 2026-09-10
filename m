From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Thu, 10 Sep 2026 07:34:09 +0000
Message-ID: <236729.c5614873527@nixpkgs.nixlore.dev>
In-Reply-To: <236729@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#issuecomment-5614873527
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just sent https://github.com/NixOS/nixpkgs/pull/561827 with a simpler alternate approach that doesn't involve `DynamicUser`, cleanup of residual permissions, or any changes to the configuration surface.

While using separate users for each syncoid job is a worthy goal, I don't think it's necessary to solve #259390.
