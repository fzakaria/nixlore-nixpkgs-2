From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotatogram-desktop: 1.2 -> 1.3.5
Date: Sat, 20 Feb 2021 19:21:43 +0000
Message-ID: <113813.c782736021@nixpkgs.nixlore.dev>
In-Reply-To: <113813@nixpkgs.nixlore.dev>
References: <113813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113813#issuecomment-782736021
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I planned to update as soon as there will be a stable release based on a newer tdesktop version since build process changed a lot (e.g. there are no PACKAGED options for each library).

There are two problems though:
1. 1.3.5 is based on a tdesktop version with a big fonts bug, so update should be to 1.3.4 or some patching is needed.
2. 1.3.5 is based on a tdesktop version which started to use GTK for mandatory features, so it should be enabled (and patching must be done in order to let it find GTK with dlopen).
