From: "toelke" <toelke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: fix broken interpreter after recent update
Date: Mon, 16 Jan 2023 09:42:23 +0000
Message-ID: <209844.c1383761498@nixpkgs.nixlore.dev>
In-Reply-To: <209844@nixpkgs.nixlore.dev>
References: <209844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209844#issuecomment-1383761498
X-GitHub-Login: toelke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I forgot that `file` would not  follow symlinks by default :-D

Can you also do `file -L $(which gitkraken)`?
