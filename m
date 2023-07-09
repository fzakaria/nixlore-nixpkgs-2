From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package/module request: frigate
Date: Sun, 09 Jul 2023 14:11:56 +0000
Message-ID: <136706.c1627727230@nixpkgs.nixlore.dev>
In-Reply-To: <136706@nixpkgs.nixlore.dev>
References: <136706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136706#issuecomment-1627727230
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frigate packaging happened in https://github.com/NixOS/nixpkgs/pull/214428, but it still has some issues to iron out. For example recordings of the camera stream don't work.

There is a separate ticket for libedgetpu/coral support (#188719), but we do have openvino, though there are still open TODOs with downloading the models for that.

Moonfire looks like a better thing in the long run, because frigate is really focused on their bespoke and complicated docker environment.
