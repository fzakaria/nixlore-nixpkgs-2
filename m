From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunique: fix darwin
Date: Thu, 13 May 2021 14:40:20 +0000
Message-ID: <122836.c840607147@nixpkgs.nixlore.dev>
In-Reply-To: <122836@nixpkgs.nixlore.dev>
References: <122836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122836#issuecomment-840607147
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122836` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- perl530Packages.Gtk2Unique
- perl532Packages.Gtk2Unique

  2 packages built:

- gwyddion
- libunique

Perl errors are like this: https://gist.github.com/rmcgibbo/bbf30669d83703aa6f31389dbf6cc0bf

Still a net improvement.
