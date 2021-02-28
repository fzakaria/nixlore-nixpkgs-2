From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi: Add option to symlink dmenu
Date: Sun, 28 Feb 2021 06:15:27 +0000
Message-ID: <107146.c787402998@nixpkgs.nixlore.dev>
In-Reply-To: <107146@nixpkgs.nixlore.dev>
References: <107146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107146#issuecomment-787402998
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires a rebase. The previous change added a gappsWrapper which may mess/conflict with the symlink. Should it symlink the wrapped rofi?
