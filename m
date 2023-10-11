From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] projecteur: patch udev rule
Date: Wed, 11 Oct 2023 19:46:12 +0000
Message-ID: <260492.c1758422914@nixpkgs.nixlore.dev>
In-Reply-To: <260492@nixpkgs.nixlore.dev>
References: <260492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260492#issuecomment-1758422914
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the linked issue it is not clear to me why this change is necessary, could you elaborate on this?

EDIT: Doing a quick search again the adding the GROUP should not be necessary I think, see https://github.com/systemd/systemd/issues/4288 but the uaccess tag is not well documented so there might be something wrong nonetheless.
