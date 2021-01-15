From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-horizon-client crashes upon attempting to connect
Date: Fri, 15 Jan 2021 04:45:29 +0000
Message-ID: <109312.c760642253@nixpkgs.nixlore.dev>
In-Reply-To: <109312@nixpkgs.nixlore.dev>
References: <109312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109312#issuecomment-760642253
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you give this a try on your system and let me know how it works for you?
https://github.com/buckley310/nixpkgs/tree/vmwareview
Vmware-view appears to be hardcoded to look for the proxy setting from GTK/GNOME when connecting and dies if it can't find it.
