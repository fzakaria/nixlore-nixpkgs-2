From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.mutter: 43.3 -> 43.4
Date: Mon, 27 Mar 2023 16:23:35 +0000
Message-ID: <223106.c1485444843@nixpkgs.nixlore.dev>
In-Reply-To: <223106@nixpkgs.nixlore.dev>
References: <223106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223106#issuecomment-1485444843
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah since this is some focus change, I imagine the eval is giving something like `(false, 'TypeError: global.display.focus_window is null')` if the test is failing?
