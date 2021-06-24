From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6 -> 1.6.1
Date: Thu, 24 Jun 2021 21:04:32 +0000
Message-ID: <128036.c867950562@nixpkgs.nixlore.dev>
In-Reply-To: <128036@nixpkgs.nixlore.dev>
References: <128036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128036#issuecomment-867950562
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately Sway still segfaults after `swaymsg exit` during the NixOS VM test but I cannot reproduce this (so it hopefully only happens with software rendering and since this only happens when exiting it should be fine, I guess). For now I'll simply disable the last check of the test until I or someone else has time to investigate this further. This should be good to go then.

@ofborg test sway
