From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: gnome3: Update all gnome3. packages
Date: Fri, 18 Sep 2020 15:22:02 +0000
Message-ID: <98216.c694931054@nixpkgs.nixlore.dev>
In-Reply-To: <98216@nixpkgs.nixlore.dev>
References: <98216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98216#issuecomment-694931054
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with GLib docs is that they require gtk-doc >= 1.32.1. When that is not found, it will try to clone it with Git for some reason, instead of throwing a proper error.
