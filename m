From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-profiles-daemon: init at 0.1, add service module
Date: Mon, 14 Sep 2020 12:39:09 +0000
Message-ID: <97972.c692024953@nixpkgs.nixlore.dev>
In-Reply-To: <97972@nixpkgs.nixlore.dev>
References: <97972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97972#issuecomment-692024953
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multiple-outputs hook moves gtk-doc to `devdoc` output, or to `/dev/null` if the former is not available. Add `outputs = [ "out" "devdoc" ];` between version and `src` attributes.

It does not look like there are man pages, the command for generating them is not invoked by anything: https://gitlab.freedesktop.org/hadess/power-profiles-daemon/-/blob/7b5321131a7516e1e309f48357fffa2ae909863d/docs/meson.build#L48-60
