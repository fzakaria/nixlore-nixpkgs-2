From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: add -fcommon workaround
Date: Sun, 05 Jun 2022 19:44:40 +0000
Message-ID: <176428.c1146872228@nixpkgs.nixlore.dev>
In-Reply-To: <176428@nixpkgs.nixlore.dev>
References: <176428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176428#issuecomment-1146872228
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change supposed to fix it upstream is https://github.com/digitalocean/prometheus-client-c/commit/0c1e5347bf24003e43ca1eec9e28bf1ebec75aa9. It has many small moving parts. Maybe updating the library is another option.

I personally don't use `libprom` or `coturn` and mostly trying to fix the https://github.com/NixOS/nixpkgs/pull/110571.

I'd prefer someone more familiar to handle the version change or backport. Otherwise I can get to it as well, but it will take some time.
