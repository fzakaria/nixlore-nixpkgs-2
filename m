From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: disable runtime cpu detection on darwin
Date: Thu, 11 Feb 2021 17:35:51 +0000
Message-ID: <112685.r588815794@nixpkgs.nixlore.dev>
In-Reply-To: <112685@nixpkgs.nixlore.dev>
References: <112685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112685#pullrequestreview-588815794
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> It causes compilation to fail on `aarch64-darwin`

Ok, thanks, I wasn't aware of that. This is of course more than enough reason to disable it. I just like to document why we're disabling it so that if someone tries to enable it in the future they know why it was disabled and what needs to be testet.

**Edit:** Oh and of course thanks for your fix!

Reviewed-by: primeos <primeos@users.noreply.github.com>
