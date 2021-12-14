From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-cjk: add missing serif font
Date: Tue, 14 Dec 2021 06:50:01 +0000
Message-ID: <145767.c993212103@nixpkgs.nixlore.dev>
In-Reply-To: <145767@nixpkgs.nixlore.dev>
References: <145767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145767#issuecomment-993212103
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about this a bit, I think it is the wrong approach. Sans and serif are on separate release schedules (https://github.com/googlefonts/noto-cjk/issues/179) so they should be two packages.
